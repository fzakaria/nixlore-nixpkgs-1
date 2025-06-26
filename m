From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Thu, 26 Jun 2025 06:57:05 +0000
Message-ID: <419604.rc2168311980@nixpkgs.nixlore.dev>
In-Reply-To: <419604.patch.4acc22caf616@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev> <419604.patch.4acc22caf616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#discussion_r2168311980
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,60 +1,72 @@
> [...]
> +      };
> +    };
> +    updateScript = nix-update-script { };
> +  };
>  
>    meta = {
> -    description = "Powerful terminal-based AI assistant providing intelligent coding assistance";
> +    description = "The AI coding agent built for the terminal";

```suggestion
    description = "AI coding agent built for the terminal";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
