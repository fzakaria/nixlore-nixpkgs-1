From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brasero: rename brasero-original to brasero-unwrapped; rhythmbox: use brasero-unwrapped instead of brasero
Date: Tue, 01 Oct 2024 08:45:25 +0000
Message-ID: <345381.rc1782358941@nixpkgs.nixlore.dev>
In-Reply-To: <345381.patch.67a452c21843@nixpkgs.nixlore.dev>
References: <345381@nixpkgs.nixlore.dev> <345381.patch.67a452c21843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345381#discussion_r1782358941
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhythmbox/default.nix b/pkgs/applications/audio/rhythmbox/default.nix
> @@ -21,7 +21,7 @@
>  , libgpod
>  , libmtp
>  , lirc
> -, brasero
> +, brasero-unwrapped

Add a comment you're using brasero-unwrapped so you don't pull in libdvdcss which isn't used by rhythmbox.
