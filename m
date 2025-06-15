From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-k8s-go: init at 0.3.5
Date: Sun, 15 Jun 2025 16:00:15 +0000
Message-ID: <416765.rc2148374292@nixpkgs.nixlore.dev>
In-Reply-To: <416765.patch.20dd05a4568e@nixpkgs.nixlore.dev>
References: <416765@nixpkgs.nixlore.dev> <416765.patch.20dd05a4568e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416765#discussion_r2148374292
X-GitHub-Login: rorosen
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

I'm getting an error about a hash mismatch here:

> error: hash mismatch in fixed-output derivation '/nix/store/pbgngw4xkjdvy461x723rw8h0r05pbb7-mcp-k8s-go-0.3.5-go-modules.drv':
        likely URL: (unknown)
         specified: sha256-ZThUxmfh0/cDFIzREO89qYPAWVuEmTBvxAB+3AJ/VyA=
            got:    sha256-nP9cVXV1qyYancePz1mMNq911Ou7k5nVckQzbM05HpQ=
