From: "WoutSwinkels" <WoutSwinkels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpi: init at 1.0.6
Date: Wed, 23 Oct 2024 14:37:02 +0000
Message-ID: <349522.rc1812925393@nixpkgs.nixlore.dev>
In-Reply-To: <349522.rc1811947776@nixpkgs.nixlore.dev>
References: <349522@nixpkgs.nixlore.dev> <349522.rc1811947776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349522#discussion_r1812925393
X-GitHub-Login: WoutSwinkels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpi/package.nix b/pkgs/by-name/tp/tpi/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "tpi";
> +  version = "1.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "turing-machines";
> +    repo = "tpi";
> +    rev = "v1.0.6";

I wasn't aware that I hadn't set my mail address. I use git cmd and set it for each repo separate because I have different mail addresses for GitHub, GitLab and Bitbucket as well as work and private. If I want to apply your suggestions is it preferable to create a new commit or squash the changes in the original commit?
