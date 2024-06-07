From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: 8.2-unstable-2024-04-30 -> 8.2-unstable-2024-06-13
Date: Fri, 07 Jun 2024 03:53:59 +0000
Message-ID: <316783.rc1630612983@nixpkgs.nixlore.dev>
In-Reply-To: <316783.patch.a4507a898f74@nixpkgs.nixlore.dev>
References: <316783@nixpkgs.nixlore.dev> <316783.patch.a4507a898f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316783#discussion_r1630612983
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -2,17 +2,18 @@
> [...]
> +  version = "Next-unstable-2024-06-06";
>  
>    src = fetchFromGitHub {
>      owner = "pijulius";
>      repo = "picom";
> -    rev = "e7b14886ae644aaa657383f7c4f44be7797fd5f6";
> -    hash = "sha256-YQVp5HicO+jbvCYSY+hjDTnXCU6aS3aCvbux6NFcJ/Y=";
> +    rev = "083421980af3983a4ca8bd56373303dc0282b395";

Is there a reason we are not using the latest commit here?
