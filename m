From: "dsully" <dsully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: allow nix-output-monitor to be optional
Date: Fri, 23 May 2025 14:33:43 +0000
Message-ID: <405648.rc2104729982@nixpkgs.nixlore.dev>
In-Reply-To: <405648.rc2104720600@nixpkgs.nixlore.dev>
References: <405648@nixpkgs.nixlore.dev> <405648.rc2104720600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405648#discussion_r2104729982
X-GitHub-Login: dsully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -7,14 +7,13 @@
>    fetchFromGitHub,
>    nix-update-script,
>    nvd,
> +  # Make optional as nom is AGPL. This mirrors nix-community/nh/package.nix
> +  use-nom ? true,

Hi- I was mirroring what was in https://github.com/nix-community/nh/blob/master/package.nix

What's the preference here?
