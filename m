From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planify: 4.4 -> 4.5.2
Date: Sun, 03 Mar 2024 11:28:41 +0000
Message-ID: <292203.rc1510243994@nixpkgs.nixlore.dev>
In-Reply-To: <292203.patch.b573015e0a1c@nixpkgs.nixlore.dev>
References: <292203@nixpkgs.nixlore.dev> <292203.patch.b573015e0a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292203#discussion_r1510243994
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planify/default.nix b/pkgs/applications/office/planify/default.nix
> @@ -12,26 +13,27 @@
> [...]
>  , libportal-gtk4
> +, libsecret
>  , libsoup_3
>  , pantheon
>  , sqlite
>  , webkitgtk_6_0
>  }:
> -

And also revert this change
