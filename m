From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: Improve meta.position accuracy
Date: Fri, 11 Dec 2026 13:27:58 +0000
Message-ID: <594068.rc4888331835@nixpkgs.nixlore.dev>
In-Reply-To: <594068.rc4727218045@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.rc4727218045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4888331835
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211132758.xCKrj6GhwFNgYxKpLNZVzAie2zrgcyn4fqPE2QFHLKk@z>

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -66,27 +66,27 @@ stdenv.mkDerivation (
> [...]
> +          lgpl21Plus
> +          lgpl3Plus
> +        ];
> +        maintainers = with lib.maintainers; [
> +          nickcao
> +        ];
> +        platforms = lib.platforms.unix;
> +        position = "${pos.file}:${toString pos.line}";

At this point that is just a reformatting and shouldn't be required anymore. Must have slipped in the big rebase and previous nixpkgs-fmt run. I'll drop this change.
