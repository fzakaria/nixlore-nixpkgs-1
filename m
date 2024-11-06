From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efmt: init at 0.18.2
Date: Wed, 06 Nov 2024 08:15:06 +0000
Message-ID: <341138.rc1830560156@nixpkgs.nixlore.dev>
In-Reply-To: <341138.patch.723e7d019f49@nixpkgs.nixlore.dev>
References: <341138@nixpkgs.nixlore.dev> <341138.patch.723e7d019f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341138#discussion_r1830560156
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efmt/package.nix b/pkgs/by-name/ef/efmt/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "efmt";
> +  version = "0.18.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sile";
> +    repo = pname;

usage of pname is considered anti-pattern https://github.com/NixOS/nixpkgs/issues/277994
