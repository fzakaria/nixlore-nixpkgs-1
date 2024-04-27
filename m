From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Sat, 27 Apr 2024 16:09:58 +0000
Message-ID: <303669.rc1581852693@nixpkgs.nixlore.dev>
In-Reply-To: <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1581852693
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,13 +1,72 @@
> [...]
> +
> +    pyproject = true;
>  
>      meta = with lib; {
> +      mainProgram = "plover";
>        broken = stdenv.isDarwin;
>        description = "OpenSteno Plover stenography software";
>        maintainers = with maintainers; [ twey kovirobi ];

Do you want to add yourself here too? I feel that adding yourself to the hidden packages above won't actually do much. And I currently don't use plover much, I plan on getting back to using it, but right now I'm struggling for free time (and sadly time to spend on NixOS, as you have seen)
