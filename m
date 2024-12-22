From: "lilioid" <lilioid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ietf-cli: init at v1.27
Date: Sun, 22 Dec 2024 17:29:38 +0000
Message-ID: <367404.rc1895003079@nixpkgs.nixlore.dev>
In-Reply-To: <367404.rc1894994812@nixpkgs.nixlore.dev>
References: <367404@nixpkgs.nixlore.dev> <367404.rc1894994812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367404#discussion_r1895003079
X-GitHub-Login: lilioid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ietf-cli/package.nix b/pkgs/by-name/ie/ietf-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  name = "ietf-cli";
> +  version = "1.27";
> +  format = "other";
> +
> +  src = fetchFromGitHub {
> +    owner = "paulehoffman";
> +    repo = "ietf-cli";
> +    rev = version;

done
