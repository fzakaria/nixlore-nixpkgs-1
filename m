From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninjabrain-bot: init at 1.5.1
Date: Sat, 31 Jan 2026 16:35:54 +0000
Message-ID: <342187.rc2749723437@nixpkgs.nixlore.dev>
In-Reply-To: <342187.rc2671546419@nixpkgs.nixlore.dev>
References: <342187@nixpkgs.nixlore.dev> <342187.rc2671546419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342187#discussion_r2749723437
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Ninjabrain1";
> +    repo = "Ninjabrain-Bot";
> +    tag = version;
> +    hash = "sha256-r8TpL3VLf2QHwFS+DdjxgxyuZu167fP6/lN7a8e9opM=";
> +  };
> +
> +  doCheck = false;

Doing this would also allow changing the license to GPL, rather than unfree which would be nice
