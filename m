From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-proxy-virtwl: unstable-2023-08-13 -> unstable-2023-10-27
Date: Tue, 31 Oct 2023 05:35:57 +0000
Message-ID: <264161.rc1377075674@nixpkgs.nixlore.dev>
In-Reply-To: <264161.patch.52510ff94391@nixpkgs.nixlore.dev>
References: <264161@nixpkgs.nixlore.dev> <264161.patch.52510ff94391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264161#discussion_r1377075674
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wayland-proxy-virtwl/default.nix b/pkgs/tools/wayland/wayland-proxy-virtwl/default.nix
> @@ -8,16 +8,16 @@
> [...]
> -    sha256 = "sha256-6YJv3CCED6LUSPFwYQyHUFkkvOWZGPNHVzw60b5F8+c=";
> +    rev = "cc9548c4980ff33f86d5645ce337a79bf95d6139";
> +    sha256 = "sha256-aAqbPslTu+RLQPKPJQH2iYjcI8/De2WPk5nHULdfocU=";
>    };
>  
> -  minimalOCamlVersion = "4.12";
> +  minimalOCamlVersion = "5.0";
>    duneVersion = "3";

```suggestion
```

Same here.
