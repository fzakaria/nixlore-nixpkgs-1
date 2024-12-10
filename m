From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brygada-1918: init at 3.006
Date: Tue, 10 Dec 2024 04:16:28 +0000
Message-ID: <363767.rc1877273659@nixpkgs.nixlore.dev>
In-Reply-To: <363767.patch.3d1f09578cd9@nixpkgs.nixlore.dev>
References: <363767@nixpkgs.nixlore.dev> <363767.patch.3d1f09578cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363767#discussion_r1877273659
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brygada-1918/package.nix b/pkgs/by-name/br/brygada-1918/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "kosmynkab";
> +    repo = "Brygada-1918";
> +    rev = "8325dc36ca87b8c7b8909c3e048fe90fd7e46c4b";
> +    hash = "sha256-ePehnBYFlm+iExf2Sy25PsIWvtHlys2hcCZ4cHT+H1k=";
> +  };
> +

```suggestion

  dontConfigure = true;
  dontBuild = true;

```
This doesn't actually affect the output, but it can help speed up the build a little bit
