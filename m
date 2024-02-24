From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-poi: init at 0.9.8
Date: Sat, 24 Feb 2024 14:38:36 +0000
Message-ID: <290766.rc1501565873@nixpkgs.nixlore.dev>
In-Reply-To: <290766.patch.a9bfb0a872e6@nixpkgs.nixlore.dev>
References: <290766@nixpkgs.nixlore.dev> <290766.patch.a9bfb0a872e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290766#discussion_r1501565873
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-poi/package.nix b/pkgs/by-name/gh/gh-poi/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-QpUZxho9hzmgbCFgNxwwKi6hhfyqc4b/JYKH3rP4Eb8=";
> +  };
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/seachicken/gh-poi/cmd.Version=${version}"

It looks like there is no `Version` variable in gh-poi sources.
