From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] simplex-chat-desktop: 5.8.1 -> 6.0.3
Date: Tue, 27 Aug 2024 14:17:43 +0000
Message-ID: <337536.r2263526578@nixpkgs.nixlore.dev>
In-Reply-To: <337536@nixpkgs.nixlore.dev>
References: <337536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337536#pullrequestreview-2263526578
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notice that according to `contributing.md`

```
The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
Here are some examples of backwards-compatible changes that are okay to backport:
- ✔️ New packages, modules and functions
- ✔️ Security fixes
- ✔️ Package version updates
  - ✔️ Patch versions with fixes
  - ✔️ Minor versions with new functionality, but no breaking changes

In addition, major package version updates with breaking changes are also acceptable for:
- ✔️ Services that would fail without up-to-date client software, such as `spotify`, `steam`, and `discord`
- ✔️ Security critical applications, such as `firefox` and `chromium`
```

This is a major version change, and doesn't obviously seem to be required, as the current version in stable builds fine. 

Also do note that the download page https://simplex.chat/downloads/ says that "The latest stable version is v5.8.`, but I'm pretty sure that is just outdated, they do seem to follow semver on their github repo.

Maybe this doesn't break anything and it's fine, even if it's a major version, and perhaps since it's a privacy chat tool, being up to date makes it a "security critical application".

Do you know if this introduced any breaking changes? (I don't know program this well enough to tell)
