From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lightning-terminal: init `updateScript`
Date: Sat, 19 Jul 2025 21:26:11 +0000
Message-ID: <422751.c3092580907@nixpkgs.nixlore.dev>
In-Reply-To: <422751@nixpkgs.nixlore.dev>
References: <422751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422751#issuecomment-3092580907
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Rebase on latest `master`
- [X] Add `nix` to the `PATH` of `update-hashes.sh`
- [X] Update to latest version with:
```console
$ nix-shell maintainers/scripts/update.nix --argstr package lightning-terminal --argstr commit true
```
`yarnOfflineCache` does not change this time (`0.15.0-alpha` -> `0.15.1-alpha`): 
```console
lightning-terminal $ git diff --stat v0.15.0-alpha..v0.15.1-alpha -- app
 app/src/types/generated/lnd_pb.d.ts |  20 ++++++++++++++++++++
 app/src/types/generated/lnd_pb.js   | 157 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++----
 app/src/util/tests/sampleData.ts    |   5 +++++
 3 files changed, 178 insertions(+), 4 deletions(-)
```
