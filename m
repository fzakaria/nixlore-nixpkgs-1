From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhexedit2: init at 0.8.9
Date: Thu, 05 Dec 2024 17:51:29 +0000
Message-ID: <343340.rc1871852870@nixpkgs.nixlore.dev>
In-Reply-To: <343340.rc1871549064@nixpkgs.nixlore.dev>
References: <343340@nixpkgs.nixlore.dev> <343340.rc1871549064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343340#discussion_r1871852870
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pname = "qhexedit2";
> +  version = "0.8.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "Simsys";
> +    repo = "qhexedit2";
> +    rev = "refs/tags/${finalAttrs.version}";
> +  };

The main reason I upgraded to unstable was so that I could apply the patch; while there are definitely some improvements in the master branch, it's probably worth it to use upstream releases. If https://github.com/Simsys/qhexedit2/pull/152 gets merged, I will ask for a new release to be created.

Anyway, you're right about the missing hash; I could have sworn I rebuilt it before pushing, but I guess not.
