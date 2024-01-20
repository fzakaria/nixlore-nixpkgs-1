From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: mark broken
Date: Sat, 20 Jan 2024 19:26:30 +0000
Message-ID: <277891.rc1460625305@nixpkgs.nixlore.dev>
In-Reply-To: <277891.rc1460546780@nixpkgs.nixlore.dev>
References: <277891@nixpkgs.nixlore.dev> <277891.rc1460546780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277891#discussion_r1460625305
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/f3d/default.nix b/pkgs/applications/graphics/f3d/default.nix
> @@ -30,5 +30,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ bcdarwin ];
>      platforms = with platforms; unix;
> +    broken = true; # https://github.com/NixOS/nixpkgs/issues/262328

> Sorry about the extra work.

We're talking 3 comments here, that's fine :wink: 

> I honestly would not mind information being incomplete, and it's debatable, I know. But some people do.

It makes sense, this information should be available in the referenced github issue, but the less we depend on github the better.

> Also, I'm not a commiter. So, I can only provide you my review. [Better than nothing I guess?]

Thanks for the review, it's probably easier to get attention on a reviewed PR :crossed_fingers:
