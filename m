From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Wed, 20 Nov 2024 13:49:00 +0000
Message-ID: <357444.rc1850350230@nixpkgs.nixlore.dev>
In-Reply-To: <357444.r2448675309@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev> <357444.r2448675309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#discussion_r1850350230
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kcp/default.nix b/pkgs/applications/networking/cluster/kcp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +buildGoModule rec {
> +  pname = "kubernetes-kcp";
> +  version = "0.26.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kcp-dev";
> +    repo = "kcp";
> +    rev = "v${version}";

`refs/tags/v${version}`
