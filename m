From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add rnnoise-plugin
Date: Tue, 29 Apr 2025 12:56:49 +0000
Message-ID: <402815.rc2066286443@nixpkgs.nixlore.dev>
In-Reply-To: <402815.patch.a88a7e4b7c5f@nixpkgs.nixlore.dev>
References: <402815@nixpkgs.nixlore.dev> <402815.patch.a88a7e4b7c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402815#discussion_r2066286443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -14,6 +15,8 @@
>    libv4l,
>    open-timeline-io,
>    frei0r,
> +  rnnoise-plugin,
> +  enablePlugins ? true,

Would it make sense to add a generic way to add plugins to kdendlive?
