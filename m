From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 19:53:14 +0000
Message-ID: <386368.rc1982099170@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1981960580@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1981960580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1982099170
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -598,6 +598,7 @@ in {
>    lightdm = handleTest ./lightdm.nix {};
>    lighttpd = handleTest ./lighttpd.nix {};
>    limesurvey = handleTest ./limesurvey.nix {};
> +  limine = recurseIntoAttrs (handleTest ./limine {});

Why no? #386873 seems to say otherwise. I didn't notice this on my previous review of this line, sorry
