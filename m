From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packetry: init at 0.1.0
Date: Sat, 03 Aug 2024 21:33:36 +0000
Message-ID: <332070.rc1702913757@nixpkgs.nixlore.dev>
In-Reply-To: <332070.patch.7871a4460a24@nixpkgs.nixlore.dev>
References: <332070@nixpkgs.nixlore.dev> <332070.patch.7871a4460a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332070#discussion_r1702913757
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    gtk4
> +    graphene
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A fast, intuitive USB 2.0 protocol analysis application for use with Cynthion.";

According to the [recommendations for meta attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) the description should not start with an article and provide factual information while avoid subjective language:
```suggestion
    description = "USB 2.0 protocol analysis application for use with Cynthion.";
```
