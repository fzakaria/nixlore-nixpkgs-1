From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: crowdsec firewall bouncer
Date: Sat, 23 Nov 2024 14:35:54 +0000
Message-ID: <358457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358457
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Configuration modules for:
- `crowdsec` (aka the Security Engine)
- Automatic firewall configuration (aka the Remediation Component)
  - Using appropriate bouncer depending on the system firewall configuration:
    - `crowdsec-firewall-bouncer-iptables`
    - `crowdsec-firewall-bouncer-nftables`

## Notify maintainers

@06kellyjac
@urandom2

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358457
