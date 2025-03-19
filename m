From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.emojis: init at 0.7.0
Date: Wed, 19 Mar 2025 13:26:24 +0000
Message-ID: <390828.rc2003326702@nixpkgs.nixlore.dev>
In-Reply-To: <390828.rc2001528585@nixpkgs.nixlore.dev>
References: <390828@nixpkgs.nixlore.dev> <390828.rc2001528585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390828#discussion_r2003326702
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  disabled = pythonOlder "3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "alexandrevicenzi";
> +    repo = "emojis";
> +    tag = "v0.7.0";

Added this. Though I could have sworn that another maintainer said that was an anti-pattern.
