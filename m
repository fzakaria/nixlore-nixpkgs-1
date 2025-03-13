From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow-launcher: init at 9.9.10132
Date: Thu, 13 Mar 2025 10:05:05 +0000
Message-ID: <365034.rc1993177730@nixpkgs.nixlore.dev>
In-Reply-To: <365034.patch.a195de7f3bc6@nixpkgs.nixlore.dev>
References: <365034@nixpkgs.nixlore.dev> <365034.patch.a195de7f3bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365034#discussion_r1993177730
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-launcher/package.nix b/pkgs/by-name/sh/shadow-launcher/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      libva
> +      xorg.libX11
> +      xorg.libXau
> +      xorg.libXdmcp
> +    ];
> +
> +  meta = {
> +    description = "Shadow PC is a cloud platform designed to provide users with access to high-performance Windows machine for gaming, creative work, and business applications.";

```suggestion
    description = "Cloud platform designed to provide users with access to high-performance Windows machines for gaming, creative work, and business applications";
```
To follow the style guide on meta.description
