From: "BlitDev" <BlitDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: steam-unwrapped
Date: Wed, 11 Jun 2025 19:46:04 +0000
Message-ID: <415933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415933
X-GitHub-Login: BlitDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

- Have this in your config or just **steam-unwrapped** in pkgs list:
```nix
programs.steam = {
  enable = true;
}
```

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
There's no failure logs. Just endless file download and build process freezes.
```

### Additional context

I looked in the code of the **steam-unwrapped** package, got a link to the [steam archive](https://repo.steampowered.com/steam/archive/stable/steam_1.0.0.83.tar.gz) from there.

Then I tested the download on my main machine, the symptoms are the same as in Nix. And on an external VPS server in EU, everything loads with no problem on the same link.

Obviously a problem with my ISP, or the government decided to increase censorship, my ASN is 12846. However, the problem wouldn't occur if Steam was in the cache. It's been building for quite some time now, and I can't rebuild the system for probably ~5 days.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`

### Notify maintainers

@jagajaga @Atemu @K900 @mkg20001
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415933
