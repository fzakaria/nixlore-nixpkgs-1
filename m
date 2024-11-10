From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hickory-dns
Date: Sun, 10 Nov 2024 09:47:57 +0000
Message-ID: <354953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354953
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
thread 'main' panicked at util/src/bin/dns.rs:286:5:
dns-over-rustls feature is required during compilation
note: run with RUST_BACKTRACE=1 environment variable to display a backtrace
```
[Readme about DoH](https://github.com/hickory-dns/hickory-dns?tab=readme-ov-file#dns-over-tls-and-dns-over-https)

### Steps To Reproduce
`dns --nameserver 1.1.1.1:853 --protocol tls --tls-dns-name cloudflare-dns.com query google.com A`

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@colinsane

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354953
