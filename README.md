# repo-traffic-sort

Sort your GitHub repositories by **traffic usage** (Views or Clones) using the GitHub Traffic API.

This is useful for quickly answering:

* Which of my repos are people actually using?
* What projects are getting attention right now?
* Where should I focus maintenance effort?

---

# Features

* Sort all repos by **Views** or **Clones**
* Shows **Total** + **Unique** counts
* Works with private repos (if you have access)
* Simple shell script — no external services
* Uses official GitHub Traffic API

---

# Requirements

You need the following tools installed:

| Tool   | Purpose                 |
| ------ | ----------------------- |
| `gh`   | GitHub CLI / API access |
| `jq`   | JSON parsing            |
| `bash` | Script runtime          |

---

# Installation

## openSUSE

```bash
sudo zypper install gh jq bash
```

## Ubuntu / Debian

```bash
sudo apt install gh jq bash
```

## RHEL / Rocky / Alma

```bash
sudo dnf install gh jq bash
```

## macOS

```bash
brew install gh jq
```

## OpenBSD

```bash
pkg_add gh jq bash
```

---

# GitHub Authentication

Authenticate the GitHub CLI:

```bash
gh auth login
```

Recommended options:

* GitHub.com
* HTTPS
* Login via browser

Verify:

```bash
gh auth status
```

---

# Usage

Make script executable:

```bash
chmod +x repo-traffic-sort.sh
```

## Sort by Views

```bash
./repo-traffic-sort.sh views
```

## Sort by Clones

```bash
./repo-traffic-sort.sh clones
```

---

# Example Output

```
REPO                                 TOTAL   UNIQUES
----                                 -----   -------
observability-lab                      842       120
zabbix-plan9-agent                     615        77
daemon-zone-site                       402        55
openbsd-tuning                         211        33
```

---

# Metrics Explained

| Metric  | Meaning                           |
| ------- | --------------------------------- |
| TOTAL   | Total views/clones (last 14 days) |
| UNIQUES | Unique visitors/cloners           |

Notes:

* Data window is limited to **14 days** by GitHub
* Resets automatically
* Only includes observable GitHub traffic

---

# Limitations

GitHub Traffic API does **not** include:

* Private/internal clones
* Vendored code usage
* Package manager downloads
* Air‑gapped environments

So treat traffic as a **visibility signal**, not absolute usage.

---

# Troubleshooting

## "Must have push access" error

You only get traffic stats for repos you own or can push to.

---

## Empty / zero results

Possible causes:

* No traffic in last 14 days
* Newly created repo
* Private repo without recent activity

---

## jq errors

Ensure jq is installed:

```bash
jq --version
```

---

# Future Ideas

Potential enhancements:

* CSV export
* Stars + forks ranking
* Dependency graph integration
* Org repo support
* Time‑series collection
* Grafana dashboard

PRs welcome 😄

---

# License

MIT 

---

# Author

Built for answering the eternal question:

> "Are people actually using my stuff?"

