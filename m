From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulloak: init at 0.5.4
Date: Sun, 19 Nov 2023 17:42:55 +0000
Message-ID: <268113.rc1398465010@nixpkgs.nixlore.dev>
In-Reply-To: <268113.patch.47d0bc0060d7@nixpkgs.nixlore.dev>
References: <268113@nixpkgs.nixlore.dev> <268113.patch.47d0bc0060d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268113#discussion_r1398465010
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulloak/package.nix b/pkgs/by-name/bu/bulloak/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "bulloak";
> +    rev = "v${version}";
> +    hash = "sha256-lUTMQMBqCezuUsfvuYSCBFsokoY3bPoJDGWL90EjVqY=";
> +  };
> +
> +  cargoHash = "sha256-LH96e/dBbv4J7g7wzh3/vL+PzZn779zUMBgio6w3rJw=";
> +
> +  doCheck = false;

Leaving a comment why tests disabled is always a good idea.
