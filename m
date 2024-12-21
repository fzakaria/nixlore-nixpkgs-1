From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sat, 21 Dec 2024 14:46:48 +0000
Message-ID: <367042.rc1894640996@nixpkgs.nixlore.dev>
In-Reply-To: <367042.rc1894603917@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.rc1894603917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1894640996
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.4.2";
> +in
> +
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +  src = fetchFromGitHub {
> +    owner = "Dark-Alex-17";
> +    repo = pname;

Thanks for the explanation. I have changed it to the fixed string.

I have also included the update script and squashed all commits into one. Not sure setting the script explicitly is necessary, the information is a bit sparse.
