From: "goose121" <goose121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] exfetch: init at 1.3.5
Date: Sat, 28 Jun 2025 19:32:05 +0000
Message-ID: <420636.rc2173503454@nixpkgs.nixlore.dev>
In-Reply-To: <420636.rc2173501219@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev> <420636.rc2173501219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636#discussion_r2173503454
X-GitHub-Login: goose121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.3.5";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "Izder456";
> +    repo = "exfetch";
> +    tag = version;
> +    hash = "";

Yeah, I just incorporated your changes in github and am going to amend locally; thanks for your help
