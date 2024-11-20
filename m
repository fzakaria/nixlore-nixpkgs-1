From: "rytswd" <rytswd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Wed, 20 Nov 2024 14:48:48 +0000
Message-ID: <357444.rc1850453261@nixpkgs.nixlore.dev>
In-Reply-To: <357444.rc1850349759@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev> <357444.rc1850349759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#discussion_r1850453261
X-GitHub-Login: rytswd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kcp/default.nix b/pkgs/applications/networking/cluster/kcp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    # package = kubernetes-kcp;
> +    command = "kcp --version";
> +    # NOTE: Once the go.mod version is pulled in, the version info here needs
> +    # to be also updated.
> +    version = "v${version}";
> +  };
> +
> +  meta = with lib; {

Ah thanks for the catch, I checked out other Kubernetes related package and got it over here. This is fixed in the latest commit (squashed / force-pushed).
