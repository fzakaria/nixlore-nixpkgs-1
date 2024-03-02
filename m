From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sat, 02 Mar 2024 18:09:04 +0000
Message-ID: <289690.rc1510014700@nixpkgs.nixlore.dev>
In-Reply-To: <289690.r1912699586@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.r1912699586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1510014700
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/default.nix b/pkgs/development/tools/misc/texinfo/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +let
> +  meta = {
> +    description = "The GNU documentation system";
> +    homepage = "https://www.gnu.org/software/texinfo/";
> +    changelog = "https://git.savannah.gnu.org/cgit/texinfo.git/plain/NEWS";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ vrthra oxij ];

`vrthra` is soft-retired. You can remove themm.
