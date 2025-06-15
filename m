From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-k8s-go: init at 0.3.5
Date: Sun, 15 Jun 2025 21:07:04 +0000
Message-ID: <416765.rc2148827081@nixpkgs.nixlore.dev>
In-Reply-To: <416765.rc2148374292@nixpkgs.nixlore.dev>
References: <416765@nixpkgs.nixlore.dev> <416765.rc2148374292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416765#discussion_r2148827081
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-k8s-go/package.nix b/pkgs/by-name/mc/mcp-k8s-go/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "strowk";
> +    repo = "mcp-k8s-go";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-6DKhcUwXBap7Ts+T46GJJxKS6LXTfScZZEQV0PhuVfQ=";
> +  };
> +
> +  vendorHash = "sha256-ZThUxmfh0/cDFIzREO89qYPAWVuEmTBvxAB+3AJ/VyA=";

somehow i had the hash wrong (idk why, it still build on my laptop), should be fixed now.
