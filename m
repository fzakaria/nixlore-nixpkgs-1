From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nix_2.18.1_=E2=86=92_2.19.2?=
Date: Thu, 21 Dec 2023 00:01:47 +0000
Message-ID: <275380.c1865293822@nixpkgs.nixlore.dev>
In-Reply-To: <275380@nixpkgs.nixlore.dev>
References: <275380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275380#issuecomment-1865293822
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know much about the Nix release process but I'm using [nixVersions.nix_2_19](https://search.nixos.org/packages?channel=unstable&query=nixVersions.nix_2_19) on unstable to fix https://github.com/NixOS/nix/issues/5759.

Not sure if it's stable yet since 2.19.2 gives me these warnings when rebuilding:

```
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
```
