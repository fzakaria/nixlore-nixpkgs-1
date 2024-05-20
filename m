From: "gcleroux" <gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Mon, 20 May 2024 19:52:19 +0000
Message-ID: <295447.rc1607206917@nixpkgs.nixlore.dev>
In-Reply-To: <295447.rc1602877893@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.rc1602877893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1607206917
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -17,12 +17,15 @@ appimageTools.wrapAppImage rec {
>      # Workaround for https://github.com/Dygmalab/Bazecor/issues/370
>      postExtract = ''
>        substituteInPlace \
> -        $out/usr/lib/bazecor/resources/app/.webpack/main/index.js \
> -        --replace \
> +        $out/usr/lib/${pname}/resources/app/.webpack/main/index.js \

> This is raised in this issue: #277994

Which has been opened months ago without any new updates since January. Like I stated earlier, I think this is a waste of time and energy and this whole debate is quite pointless.

I will update the PR according to #277994 because I feel like we wasted entirely too much time and energy over something so irrelevant.

@Aleksanaa https://github.com/gcleroux/nixpkgs/commit/6eaf1f83d88cd0fea485490114376e60051eeb8b
