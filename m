From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: 0.0.9 -> 0.0.9-unstable-2024-08-15
Date: Wed, 21 Aug 2024 07:32:25 +0000
Message-ID: <334910.rc1724560401@nixpkgs.nixlore.dev>
In-Reply-To: <334910.patch.65b1b54ce2be@nixpkgs.nixlore.dev>
References: <334910@nixpkgs.nixlore.dev> <334910.patch.65b1b54ce2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334910#discussion_r1724560401
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/iamb/default.nix b/pkgs/applications/networking/instant-messengers/iamb/default.nix
> @@ -8,16 +8,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "iamb";
> -  version = "0.0.9";
> +  version = "0.0.9-unstable-2024-08-15";

```suggestion
  version = "0.0.10";
```
