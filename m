From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sat, 28 Oct 2023 04:59:02 +0000
Message-ID: <263242.rc1375167391@nixpkgs.nixlore.dev>
In-Reply-To: <263242.patch.d9b8f117c6be@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.patch.d9b8f117c6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375167391
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6975,6 +6975,8 @@ self: super: with self; {
>  
>    mpmath = callPackage ../development/python-modules/mpmath { };
>  
> +  mpris_server = callPackage ../development/python-modules/mpris_server { };

```suggestion
  mpris-server = callPackage ../development/python-modules/mpris-server { };
```
