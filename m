From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: add meta.mainProgram
Date: Tue, 05 Mar 2024 04:44:14 +0000
Message-ID: <276705.rc1512127162@nixpkgs.nixlore.dev>
In-Reply-To: <276705.patch.51f6fbefdce3@nixpkgs.nixlore.dev>
References: <276705@nixpkgs.nixlore.dev> <276705.patch.51f6fbefdce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276705#discussion_r1512127162
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -171,6 +171,7 @@ stdenv.mkDerivation rec {
>      description = "Sunshine is a Game stream host for Moonlight";

```suggestion
    description = "Game stream host for Moonlight";
```
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
