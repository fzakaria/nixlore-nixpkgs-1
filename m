From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chirp: 0.4.0-unstable-2024-08-06 -> 0.4.0-unstable-2024-08-31
Date: Sun, 01 Sep 2024 16:15:14 +0000
Message-ID: <338754.rc1740156097@nixpkgs.nixlore.dev>
In-Reply-To: <338754.patch.6ddbfadefcc0@nixpkgs.nixlore.dev>
References: <338754@nixpkgs.nixlore.dev> <338754.patch.6ddbfadefcc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338754#discussion_r1740156097
X-GitHub-Login: Emantor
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

What is the reason for this change? Do we pin python applications to specific python versions now?
