From: "camcalaquian" <camcalaquian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ory-hydra: init at 2.3.0
Date: Thu, 06 Mar 2025 13:33:07 +0000
Message-ID: <387533.rc1983363880@nixpkgs.nixlore.dev>
In-Reply-To: <387533.rc1983095489@nixpkgs.nixlore.dev>
References: <387533@nixpkgs.nixlore.dev> <387533.rc1983095489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387533#discussion_r1983363880
X-GitHub-Login: camcalaquian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGoModule rec {
> +  pname = "ory-hydra";
> +  version = "2.3.0";
> +  commit = "ee8c339ddada3a42529c0416897abc32bad03bbb";
> +  src = fetchFromGitHub {
> +    owner = "ory";
> +    repo = "hydra";
> +    rev = "v${version}";

I am unable to build the package if I rename this to tag. Looking at `doc/languages-frameworks/go.section.md` rev seems to be a required field.
