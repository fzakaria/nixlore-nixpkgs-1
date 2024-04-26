From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: n8n
Date: Fri, 26 Apr 2024 18:44:42 +0000
Message-ID: <307029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307029
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build n8n

### Build log

https://gist.github.com/longregen/9324f92cbebc287b04ecb38df1f876dc (from @longregen: https://github.com/NixOS/nixpkgs/pull/301508#issuecomment-2074947953)

### Additional context

Bisected to 036605d16b4b6b3ce5163650a13d7b9df522d1c6. Would be fixed by #306544, but that's now closed due to marsam's departure from the community; filing this issue to avoid the breakage getting lost.

### Notify maintainers

@freezeboy @K900

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307029
