From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] h5glance: init at 0.9
Date: Wed, 19 Feb 2025 15:06:04 +0000
Message-ID: <383403.rc1961855389@nixpkgs.nixlore.dev>
In-Reply-To: <383403.patch.fc59b1b651d4@nixpkgs.nixlore.dev>
References: <383403@nixpkgs.nixlore.dev> <383403.patch.fc59b1b651d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383403#discussion_r1961855389
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h5/h5glance/package.nix b/pkgs/by-name/h5/h5glance/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "h5glance";
> +  version = "0.9";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "European-XFEL";
> +    repo = "h5glance";
> +    rev = version;

`tag = version`
