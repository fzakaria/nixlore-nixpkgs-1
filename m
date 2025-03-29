From: "thbemme" <thbemme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Sat, 29 Mar 2025 11:54:16 +0000
Message-ID: <386514.c2763322613@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2763322613
X-GitHub-Login: thbemme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get this PR compiled. I'm using a minimal test VM with flakes and unstable packages. When I want to test a PR,  I override the input with
```shell
nix flake update --override-input nixpkgs-unstable github:NixOS/nixpkgs/gnome
```
followed by a rebuild
```shell
nh os build
```
Latest error:
```shell
tinysparql-3.9.1 failed with exit code 1 after ⏱ 2m47s in checkPhase
```
Is there any more reliable way to test those large PRs or should a just wait with testing till all checks are green?
