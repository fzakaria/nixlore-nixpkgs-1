From: "baongoc124" <baongoc124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-language-server: init at 0.3.4
Date: Tue, 15 Apr 2025 00:05:31 +0000
Message-ID: <398544.rc2043195910@nixpkgs.nixlore.dev>
In-Reply-To: <398544.rc2042883250@nixpkgs.nixlore.dev>
References: <398544@nixpkgs.nixlore.dev> <398544.rc2042883250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398544#discussion_r2043195910
X-GitHub-Login: baongoc124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-language-server/package.nix b/pkgs/by-name/do/docker-language-server/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  vendorHash = "sha256-Odyc1pGp52f8S2bXT7v4Rpk2H3vxr+DghsNcFUVU62k=";
> +
> +  nativeCheckInputs = [
> +    docker
> +    gotestsum
> +  ];
> +
> +  checkPhase = ''

@kirillrdy Thank you. Good point. I updated checkPhase to run hooks.
