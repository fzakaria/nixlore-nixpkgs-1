From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: 1.5.28 -> 1.5.29
Date: Tue, 27 Feb 2024 20:11:27 +0000
Message-ID: <277423.rc1504912382@nixpkgs.nixlore.dev>
In-Reply-To: <277423.rc1493858327@nixpkgs.nixlore.dev>
References: <277423@nixpkgs.nixlore.dev> <277423.rc1493858327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277423#discussion_r1504912382
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -154,6 +146,7 @@ stdenv.mkDerivation rec {
>      isocodes
>      json-glib
>      libnotify
> +    libdbusmenu-gtk3

Is there a course of action you'd suggest I take here? I hate to add new dependencies on dead libraries, but I'd also hate to regress on appindicator support.
