From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] exfetch: init at 1.3.5
Date: Sat, 28 Jun 2025 07:08:14 +0000
Message-ID: <420636.rc2173152652@nixpkgs.nixlore.dev>
In-Reply-To: <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev> <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636#discussion_r2173152652
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildPhase = ''
> +    make bin/exfetch
> +  '';
> +
> +  checkPhase = "";
> +
> +  meta = {
> +    description = "a shell-extensible fetching utility aiming to be a spiritual successor to crfetch, written in crystal";

```suggestion
    description = "Shell-extensible fetching utility aiming to be a spiritual successor to crfetch, written in crystal";
```
