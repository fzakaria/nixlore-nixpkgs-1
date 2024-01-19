From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv: refactor
Date: Fri, 19 Jan 2024 12:20:18 +0000
Message-ID: <281239.rc1458917874@nixpkgs.nixlore.dev>
In-Reply-To: <281239.rc1458218830@nixpkgs.nixlore.dev>
References: <281239@nixpkgs.nixlore.dev> <281239.rc1458218830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281239#discussion_r1458917874
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ff2mpv/default.nix b/pkgs/applications/misc/ff2mpv/default.nix
> @@ -1,17 +1,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "woodruffw";
> -    repo = pname;
> -    rev = "v${version}";
> +    repo = "ff2mpv";
> +    rev = "v${finalAttrs.version}";
>      sha256 = "sha256-sxUp/JlmnYW2sPDpIO2/q40cVJBVDveJvbQMT70yjP4=";

Done.
