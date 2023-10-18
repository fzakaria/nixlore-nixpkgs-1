From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ofborg maintainer ping does not work for mkXfceDerivation packages
Date: Wed, 18 Oct 2023 12:16:11 +0000
Message-ID: <261819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261819
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Looking at my filed [Xfce PRs](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+label%3A%226.topic%3A+xfce%22+author%3Abobby285271) ofborg does not ping `@romildo` in most cases.

### Steps To Reproduce

I am thinking of

```
$ nix-instantiate -E 'with import ./. {}; builtins.unsafeGetAttrPos "version" xfce.xfconf' --eval
null
```

### Expected behavior

ofborg pings people, or the above command does not print `null` (I guess)

### Screenshots

*No response.*

### Additional context

*No response.*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261819
