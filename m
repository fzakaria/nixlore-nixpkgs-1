From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lsp: init at 0.1.0
Date: Thu, 26 Jun 2025 06:47:51 +0000
Message-ID: <420044.rc2168294685@nixpkgs.nixlore.dev>
In-Reply-To: <420044.patch.d6e9e4dd51e7@nixpkgs.nixlore.dev>
References: <420044@nixpkgs.nixlore.dev> <420044.patch.d6e9e4dd51e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420044#discussion_r2168294685
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "Language server implementation for systemd unit files made in Rust";
> +    homepage = "https://github.com/JFryy/systemd-lsp";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ mahyarmirrashed ];

```suggestion
    maintainers = with lib.maintainers; [ mahyarmirrashed ];
    mainProgram = "systemd-lsp";
```
Is that the right executable name?
