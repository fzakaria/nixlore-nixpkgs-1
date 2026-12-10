From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 10 Dec 2026 18:12:05 +0000
Message-ID: <596440.rc4876960293@nixpkgs.nixlore.dev>
In-Reply-To: <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4876960293
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210181205.2-gc6WEJqhXi2F_ws9hQW8loaA5mRb7ChzEJ8CTpjKY@z>

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    rev = "v0.8.3";
> +    hash = "sha256-h6kohM+NxvQ89R9NEXZcYBG2wPOuB4mcyPfofKrx9wQ=";
> +  };
> +
> +  zstd = fetchFromGitHub {
> +    owner = "facebook";
> +    repo = "zstd";
> +    rev = "33618c8";

Don't use short revisions for FODs
