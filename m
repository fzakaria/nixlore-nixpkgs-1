From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chirp: 0.4.0-unstable-2024-08-06 -> 0.4.0-unstable-2024-08-31
Date: Sun, 01 Sep 2024 19:13:23 +0000
Message-ID: <338754.rc1740179929@nixpkgs.nixlore.dev>
In-Reply-To: <338754.rc1740156097@nixpkgs.nixlore.dev>
References: <338754@nixpkgs.nixlore.dev> <338754.rc1740156097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338754#discussion_r1740179929
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
> @@ -3,12 +3,12 @@
>  , writeShellScript
>  , glib
>  , gsettings-desktop-schemas
> -, python3
> +, python311

I guess it was some issue with 3.12, but it looks ok now. Well, removed pinning.
