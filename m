From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfarranger: add libhandy
Date: Mon, 12 Feb 2024 17:18:49 +0000
Message-ID: <288272.rc1486520661@nixpkgs.nixlore.dev>
In-Reply-To: <288272.rc1486502618@nixpkgs.nixlore.dev>
References: <288272@nixpkgs.nixlore.dev> <288272.rc1486502618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288272#discussion_r1486520661
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfarranger/default.nix b/pkgs/applications/misc/pdfarranger/default.nix
> @@ -4,16 +4,17 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = "refs/tags/${version}";
> +    owner = "pdfarranger";
> +    repo = "pdfarranger";
> +    rev = version;

> I think we should keep

Ok I've reverted it back to that.
