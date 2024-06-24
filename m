From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyrd: add darwin platform
Date: Mon, 24 Jun 2024 09:27:02 +0000
Message-ID: <322036.rc1650672208@nixpkgs.nixlore.dev>
In-Reply-To: <322036.rc1650189516@nixpkgs.nixlore.dev>
References: <322036@nixpkgs.nixlore.dev> <322036.rc1650189516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322036#discussion_r1650672208
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wyrd/default.nix b/pkgs/tools/misc/wyrd/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>      downloadPage = "http://pessimization.com/software/wyrd/";
>      license = licenses.gpl2Only;
>      maintainers = [ maintainers.prikhi ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

Thanks for the suggestion, @DontEatOreo, I've made the change in the latest force-push to this PR branch.
