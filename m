From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.15.11 -> 0.3.16.8
Date: Fri, 30 May 2025 07:30:55 +0000
Message-ID: <412172.c2921476763@nixpkgs.nixlore.dev>
In-Reply-To: <412172@nixpkgs.nixlore.dev>
References: <412172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412172#issuecomment-2921476763
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is still broken but this isn't different from before.

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ywjck04af6q28n5f3lm5cg4fq3jkzcna-LM-Studio-0.3.16-8-arm64.dmg
Creating temp directory
Mounting DMG file into "/tmp/nix-xEJxNqX8TG"
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 288: /usr/bin/hdiutil: Operation not permitted
Copying extracted content into "sourceRoot"
cp: cannot stat '/tmp/nix-xEJxNqX8TG/LM Studio.app': No such file or directory
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/ywjck04af6q28n5f3lm5cg4fq3jkzcna-LM-Studio-0.3.16-8-arm64.dmg
Ejecting temp directory
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 281: /usr/bin/hdiutil: Operation not permitted
```
