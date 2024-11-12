From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airdrop-cli: init at 0-unstable-2024-04-13
Date: Tue, 12 Nov 2024 22:05:00 +0000
Message-ID: <355209.rc1838832360@nixpkgs.nixlore.dev>
In-Reply-To: <355209.rc1837987797@nixpkgs.nixlore.dev>
References: <355209@nixpkgs.nixlore.dev> <355209.rc1837987797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355209#discussion_r1838832360
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airdrop-cli/package.nix b/pkgs/by-name/ai/airdrop-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Use Airdrop from the CLI on macOS written in Swift";
> +    homepage = "https://github.com/vldmrkl/airdrop-cli";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ enzime ];
> +    mainProgram = "airdrop";

Fixed 👍
