From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 14 Aug 2024 14:50:08 +0000
Message-ID: <323927.rc1717084015@nixpkgs.nixlore.dev>
In-Reply-To: <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1717084015
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  gitMinimal,
> +  portaudio,
> +}:
> +
> +let
> +  python3 = python311.override {
> +    self = python3;
> +    packageOverrides = _: super: { tree-sitter = super.tree-sitter0_21; };

```suggestion
    packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
```
and please rebase on master.
