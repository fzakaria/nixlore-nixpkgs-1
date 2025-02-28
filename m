From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aonsoku: init at 0.8.3
Date: Fri, 28 Feb 2025 08:14:56 +0000
Message-ID: <385245.rc1974990693@nixpkgs.nixlore.dev>
In-Reply-To: <385245.rc1974557110@nixpkgs.nixlore.dev>
References: <385245@nixpkgs.nixlore.dev> <385245.rc1974557110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385245#discussion_r1974990693
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    libsoup_2_4
> +    webkitgtk_4_1
> +    glib-networking

Yes, it is.
If you prefer keeping it unordered, you sure can. In this case, mark this change request as resolved.
