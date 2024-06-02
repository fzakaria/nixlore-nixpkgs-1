From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Sun, 02 Jun 2024 21:47:09 +0000
Message-ID: <305817.rc1623657958@nixpkgs.nixlore.dev>
In-Reply-To: <305817.patch.bc72d82bbdc4@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev> <305817.patch.bc72d82bbdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#discussion_r1623657958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -5,15 +5,15 @@
>  , withContrib ? true
>  }:
>  
> -stdenv.mkDerivation rec {
> -  version = "20231221";
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "20240425";
>    pname = "neomutt";

```suggestion
  pname = "neomutt";
  version = "20240425";
```
