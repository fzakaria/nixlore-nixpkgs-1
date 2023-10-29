From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numbat: init at 1.6.3
Date: Sun, 29 Oct 2023 23:06:24 +0000
Message-ID: <264241.rc1375531871@nixpkgs.nixlore.dev>
In-Reply-To: <264241.rc1375520419@nixpkgs.nixlore.dev>
References: <264241@nixpkgs.nixlore.dev> <264241.rc1375520419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264241#discussion_r1375531871
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "numbat";
> +    rev = "v${version}";
> +    hash = "sha256-r6uPe2NL+6r/fKjf0C/5DLdB5YP3SIo8g8EsDxKP/3g=";
> +  };
> +
> +  cargoHash = "sha256-MPqJjCfIwgK8QigWQYfWAYlg9RNMzF4x+0SprS0raKY=";
> +
> +  buildNoDefaultFeatures = true;

Sounds good!
