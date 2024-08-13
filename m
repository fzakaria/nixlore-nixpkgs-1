From: "Saiv46" <Saiv46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Monero
Date: Tue, 13 Aug 2024 09:58:25 +0000
Message-ID: <334345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334345
X-GitHub-Login: Saiv46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`--confirm-external-bind` parameter missing
```
E --rpc-bind-ip permits inbound unencrypted external connections. Consider SSH tunnel or SSL proxy instead. Override with --confirm-external-bind
```
### Steps To Reproduce
```
{
  services.monero = {
    enable = true;
    dataDir = "/srv/monero";
    rpc = { address = "::"; };
  };
}
```
### Expected behavior
Monero node must start, or an option must be present to override this error.

### Notify maintainers
- @rnhmjoj

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334345
