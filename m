From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Sun, 29 Jun 2025 14:58:33 +0000
Message-ID: <419604.rc2173787676@nixpkgs.nixlore.dev>
In-Reply-To: <419604.rc2173785798@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev> <419604.rc2173785798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#discussion_r2173787676
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,60 +1,137 @@
> [...]
> +  version = "0.1.162";
>    src = fetchFromGitHub {
>      owner = "sst";
>      repo = "opencode";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-wniGu8EXOI2/sCI7gv2luQgODRdes7tt1CoJ6Gs09ig=";
> +    tag = "v${version}";
> +    hash = "sha256-GNF7SWMh9FZjmL3EV0pT6gsR3HeEWZ+SpNWaParRwho=";

Both `version` and `src` are defined in a `let` expression since they are shared across all three declarations (`opencode-tui`, `opencode-node-modules`, and `opencode`). I don't know how I could solve this differently.
