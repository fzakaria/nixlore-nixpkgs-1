From: "justinlime" <justinlime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsix: Fix Font Issues
Date: Sun, 21 Jan 2024 22:42:10 +0000
Message-ID: <281392.rc1461184664@nixpkgs.nixlore.dev>
In-Reply-To: <281392.rc1458122307@nixpkgs.nixlore.dev>
References: <281392@nixpkgs.nixlore.dev> <281392.rc1458122307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281392#discussion_r1461184664
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/lsix/default.nix b/pkgs/tools/graphics/lsix/default.nix
> @@ -1,17 +1,17 @@
> [...]
>    pname = "lsix";
>    version = "1.8.2";
>  
>    src = fetchFromGitHub {
>      owner = "hackerb9";
> -    repo = pname;
> -    rev = version;
> +    repo = finalAttrs.pname;

I believe i've fixed the changes you requested
