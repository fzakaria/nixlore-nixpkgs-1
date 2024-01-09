From: "wrhight" <wrhight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: crowdsec-firewall-bouncer-iptables
Date: Tue, 09 Jan 2024 17:32:05 +0000
Message-ID: <279874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279874
X-GitHub-Login: wrhight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`crowdsec-firewall-bouncer-iptables` fetches decisions using the CrowdSec API and adds them to a blocklist used by IPTables.

**Metadata**

* homepage URL: https://docs.crowdsec.net/u/bouncers/firewall/
* source URL:https://github.com/crowdsecurity/cs-firewall-bouncer
* license: MIT
* platforms: Linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc


`crowdsec` was added as part of https://github.com/NixOS/nixpkgs/issues/155822 but the bouncers are missing. Bouncers actually apply decisions made by the security engine, so without this package, it's not that useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279874
