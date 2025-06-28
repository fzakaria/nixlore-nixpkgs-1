From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] exfetch: init at 1.3.5
Date: Sat, 28 Jun 2025 06:54:32 +0000
Message-ID: <420636.rc2173150090@nixpkgs.nixlore.dev>
In-Reply-To: <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev> <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636#discussion_r2173150090
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  buildPhase = ''
> +    make bin/exfetch
> +  '';
> +
> +  checkPhase = "";

```suggestion
  doCheck = false;
```
Do not modify phases, there are cleaner flags for disabling them
