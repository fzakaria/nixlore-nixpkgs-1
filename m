From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-framework: use tag in src, add updater
Date: Mon, 30 Dec 2024 08:11:19 +0000
Message-ID: <368237.rc1899355796@nixpkgs.nixlore.dev>
In-Reply-To: <368237.patch.7de2a23f8ce7@nixpkgs.nixlore.dev>
References: <368237@nixpkgs.nixlore.dev> <368237.patch.7de2a23f8ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368237#discussion_r1899355796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-framework/package.nix b/pkgs/by-name/co/cook-framework/package.nix
> @@ -11,22 +12,24 @@ buildGoModule rec {
> [...]
>    meta = {
> +    mainProgram = "cook";
>      description = "Wordlist generator, splitter, merger, finder, saver for security researchers, bug bounty and hackers";
>      homepage = "https://github.com/glitchedgitz/cook";
>      changelog = "https://github.com/glitchedgitz/cook/releases/tag/v${version}";
>      license = lib.licenses.mit;
> -    mainProgram = "cook";
>      maintainers = with lib.maintainers; [ tomasajt ];

Why moving this here ?
I think that we would prefer keeping the description in firsts. According to me, it was at the right place.
