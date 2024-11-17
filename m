From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: fetch from the original fossil instance; 1.2 -> 1.2.1
Date: Sun, 17 Nov 2024 22:08:17 +0000
Message-ID: <355278.rc1845665017@nixpkgs.nixlore.dev>
In-Reply-To: <355278.rc1837248798@nixpkgs.nixlore.dev>
References: <355278@nixpkgs.nixlore.dev> <355278.rc1837248798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355278#discussion_r1845665017
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -3,18 +3,17 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "ObjFW";
> -    repo = "ObjFW";
> -    rev = "refs/tags/1.2-release";
> +  src = fetchfossil {
> +    url = "https://objfw.nil.im/home";
> +    rev = "7669b5f9d4846fd289d17f2f078c113dc8c92179ce4563256f98850660bb34d4";

turns out I was wrong, PR is updated now
