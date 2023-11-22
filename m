From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foliate: 2.6.4 -> 3.0.1
Date: Wed, 22 Nov 2023 11:52:22 +0000
Message-ID: <267929.rc1401932240@nixpkgs.nixlore.dev>
In-Reply-To: <267929.patch.fb87c6f737b6@nixpkgs.nixlore.dev>
References: <267929@nixpkgs.nixlore.dev> <267929.patch.fb87c6f737b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267929#discussion_r1401932240
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -1,43 +1,70 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, meson
> +, gettext
> +, glib
> +, gjs
> +, ninja
> +, python3

Not needed.
