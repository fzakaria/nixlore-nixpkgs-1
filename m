From: "e-v-o-l-v-e" <e-v-o-l-v-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] local-content-share: init at 31
Date: Tue, 01 Jul 2025 06:51:24 +0000
Message-ID: <421331.rc2176574300@nixpkgs.nixlore.dev>
In-Reply-To: <421331.rc2176192455@nixpkgs.nixlore.dev>
References: <421331@nixpkgs.nixlore.dev> <421331.rc2176192455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421331#discussion_r2176574300
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-content-share/package.nix b/pkgs/by-name/lo/local-content-share/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +buildGoModule (finalAttrs: {
> +  pname = "local-content-share";
> +  version = "31";
> +
> +  src = fetchFromGitHub {
> +    owner = "Tanq16";
> +    repo = finalAttrs.pname;

duly noted
