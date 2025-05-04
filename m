From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxscout: init at 0.8.2
Date: Sun, 04 May 2025 07:19:29 +0000
Message-ID: <403921.rc2072540620@nixpkgs.nixlore.dev>
In-Reply-To: <403921.rc2072479193@nixpkgs.nixlore.dev>
References: <403921@nixpkgs.nixlore.dev> <403921.rc2072479193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403921#discussion_r2072540620
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "francisconeves97";
> +    repo = "jxscout";
> +    tag = "v${version}";
> +    hash = "sha256-MMTMAdj+N0jgwWnSOoBSGCyGITugtAcK/4SQAMjUcaU=";
> +  };
> +
> +  vendorHash = null;

If it's okay to use vendored modules from upstream (and they are complete), we can set `vendorHash = null`.

https://nixos.org/manual/nixpkgs/unstable/#var-go-vendorHash
