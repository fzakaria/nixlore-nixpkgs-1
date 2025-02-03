From: "ilyist" <ilyist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonlight: init at 1.3.9; discord: added option to inject moonlight client mod; maintainers: add ilys
Date: Mon, 03 Feb 2025 16:21:13 +0000
Message-ID: <378711.rc1939673508@nixpkgs.nixlore.dev>
In-Reply-To: <378711.rc1938983449@nixpkgs.nixlore.dev>
References: <378711@nixpkgs.nixlore.dev> <378711.rc1938983449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378711#discussion_r1939673508
X-GitHub-Login: ilyist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -62,6 +62,8 @@
>    openasar,
>    withVencord ? false,
>    vencord,
> +  withMoonlight ? false,

It may work, but it is probably for the best not making it compatible rn
