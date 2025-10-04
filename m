From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 04 Oct 2025 13:17:09 +0000
Message-ID: <369574.rc2403970708@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc2403886159@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc2403886159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2403970708
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    wayland
> +    wayland-scanner
> +  ];
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "Notification in the style of ShadowPlay";

> It's not gpu screen recorder specific. It's a standalone executable that can be used by any program/script that wants to display shadowplay-style notifications

This. And actually I have used it myself in some random scripts before, it's very nice!
