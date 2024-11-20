From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decktape: init at 3.14.0
Date: Wed, 20 Nov 2024 20:52:25 +0000
Message-ID: <357118.rc1850966491@nixpkgs.nixlore.dev>
In-Reply-To: <357118.patch.5cb3a67038e2@nixpkgs.nixlore.dev>
References: <357118@nixpkgs.nixlore.dev> <357118.patch.5cb3a67038e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357118#discussion_r1850966491
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decktape/package.nix b/pkgs/by-name/de/decktape/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +        lib.makeBinPath [
> +          ungoogled-chromium
> +        ]
> +      }
> +  '';
> +
> +  meta = {
> +    description = "DeckTape is a high-quality PDF exporter for HTML presentation frameworks.";

```suggestion
    description = "High-quality PDF exporter for HTML presentation frameworks";
```
