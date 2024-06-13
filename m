From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numad: 0.5 -> 0.5-unstable-2023-09-06
Date: Thu, 13 Jun 2024 00:36:51 +0000
Message-ID: <315168.rc1637306899@nixpkgs.nixlore.dev>
In-Reply-To: <315168.patch.24fbb752bfdf@nixpkgs.nixlore.dev>
References: <315168@nixpkgs.nixlore.dev> <315168.patch.24fbb752bfdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315168#discussion_r1637306899
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numad/default.nix b/pkgs/os-specific/linux/numad/default.nix
> @@ -2,19 +2,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "numad";
> -  version = "0.5";
> +  version = "1.0.0";

```suggestion
  version = "1.0.0-unstable-2023-09-06";
```
