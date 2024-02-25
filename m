From: "AsPulse" <AsPulse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-poi: init at 0.9.8
Date: Sun, 25 Feb 2024 01:06:57 +0000
Message-ID: <290766.rc1501722745@nixpkgs.nixlore.dev>
In-Reply-To: <290766.rc1501709230@nixpkgs.nixlore.dev>
References: <290766@nixpkgs.nixlore.dev> <290766.rc1501709230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290766#discussion_r1501722745
X-GitHub-Login: AsPulse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-poi/package.nix b/pkgs/by-name/gh/gh-poi/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "gh-poi";
> +  version = "0.9.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "seachicken";
> +    repo = "gh-poi";
> +    rev = "v${version}";
> +    sha256 = "sha256-QpUZxho9hzmgbCFgNxwwKi6hhfyqc4b/JYKH3rP4Eb8=";

Thanks, I fixed it!
