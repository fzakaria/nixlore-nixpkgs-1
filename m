From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Fri, 24 May 2024 03:53:24 +0000
Message-ID: <313420.rc1612701709@nixpkgs.nixlore.dev>
In-Reply-To: <313420.patch.da02d4d2cc77@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev> <313420.patch.da02d4d2cc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#discussion_r1612701709
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -1,34 +1,59 @@
> [...]
> +  wl-clipboard ? null,
> +  ydotool ? null,
> +  dmenu-wayland ? null,
> +
> +  # For backwards-compatibility
> +  tombPluginSupport ? false,
> +
> +  extraExtensions ? { },

I might be having trouble reading, but where is `extraExtensions` being used?
