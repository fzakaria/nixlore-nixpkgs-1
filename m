From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fvm: init at 3.2.1
Date: Mon, 23 Dec 2024 19:52:35 +0000
Message-ID: <367700.rc1896078466@nixpkgs.nixlore.dev>
In-Reply-To: <367700.r2521085799@nixpkgs.nixlore.dev>
References: <367700@nixpkgs.nixlore.dev> <367700.r2521085799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367700#discussion_r1896078466
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +buildDartApplication rec {
> +  pname = "fvm";
> +  version = "3.2.1";
> +  src = fetchFromGitHub {
> +    owner = "leoafarias";
> +    repo = pname;
> +    rev = "refs/tags/${version}";

`tag = version;`
