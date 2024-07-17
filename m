From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 17 Jul 2024 01:18:34 +0000
Message-ID: <326372.rc1680239877@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1679237862@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1679237862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1680239877
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,263 @@
> [...]
> +              "qpdf"
> +              "libreoffice-pdfengine"
> +              "exiftool"
> +              "pdfcpu"
> +            ]
> +          )
> +        );
> +        default = null;

The default is null, which refers to the base configuration [here](https://gotenberg.dev/docs/configuration#pdf-engines), which sets it to all engines. Will add that to the description.
