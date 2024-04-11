From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Thu, 11 Apr 2024 12:53:39 +0000
Message-ID: <297572.rc1560977968@nixpkgs.nixlore.dev>
In-Reply-To: <297572.rc1560930262@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev> <297572.rc1560930262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#discussion_r1560977968
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "katawa-shoujo-re-engineered";
> +  version = "1.4.4";
> +
> +  src = fetchFromGitHub {
> +    /*
> +      # alternative source:

The codeberg one is the main.

![image](https://github.com/NixOS/nixpkgs/assets/23431373/de368b3f-e2c9-4faf-918e-9b3b6bc5c081)
