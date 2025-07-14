From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Mon, 14 Jul 2025 14:51:19 +0000
Message-ID: <422670.c3069899031@nixpkgs.nixlore.dev>
In-Reply-To: <422670@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#issuecomment-3069899031
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422670`
Commit: `9e6cd7a906f29e8e0aa54ba6be3fec6151c382a1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gibo

---

Error logs: `x86_64-linux`

gibo
<pre>Building subPackage .
Building subPackage ./cmd
Building subPackage ./utils
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
ok  	github.com/simonwhitaker/gibo/utils	0.007s
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
Running phase: fixupPhase
@nix {"action":"setPhase","phase":"fixupPhase"}
shrinking RPATHs of ELF executables and libraries in /nix/store/vcrhy9wjb6fbm45dqa0fy3yxpd4gsi9a-gibo-3.0.14
shrinking /nix/store/vcrhy9wjb6fbm45dqa0fy3yxpd4gsi9a-gibo-3.0.14/bin/gibo
checking for references to /build/ in /nix/store/vcrhy9wjb6fbm45dqa0fy3yxpd4gsi9a-gibo-3.0.14...
patching script interpreter paths in /nix/store/vcrhy9wjb6fbm45dqa0fy3yxpd4gsi9a-gibo-3.0.14
stripping (with command strip and flags -S -p) in  /nix/store/vcrhy9wjb6fbm45dqa0fy3yxpd4gsi9a-gibo-3.0.14/bin
Running phase: installCheckPhase
@nix {"action":"setPhase","phase":"installCheckPhase"}
Executing versionCheckPhase
Did not find version 3.0.14 in the output of the command /nix/store/vcrhy9wjb6fbm45dqa0fy3yxpd4gsi9a-gibo-3.0.14/bin/gibo version
2025/07/14 14:51:16 gibo can't determine your user cache directory. Please file an issue at https://github.com/simonwhitaker/gibo/issues</pre>
