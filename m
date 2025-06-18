From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Wed, 18 Jun 2025 02:29:25 +0000
Message-ID: <408590.rc2153511732@nixpkgs.nixlore.dev>
In-Reply-To: <408590.rc2152509828@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev> <408590.rc2152509828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#discussion_r2153511732
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katrain/package.nix b/pkgs/by-name/ka/katrain/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  version = "v1.17.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "sanderland";
> +    repo = "katrain";
> +    tag = version;
> +    hash = "sha256-v0VGjxayXLbBSXs/jkYeXgbyDg+JFLgxESDuh/qbg1U=";

thanks, I had this cached somehow from when i bumped 1.16 -> 1.17
