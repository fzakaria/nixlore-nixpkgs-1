From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyto: init at 0.2.2
Date: Thu, 13 Mar 2025 16:36:33 +0000
Message-ID: <389520.rc1993915816@nixpkgs.nixlore.dev>
In-Reply-To: <389520.patch.7fb1fdd4b483@nixpkgs.nixlore.dev>
References: <389520@nixpkgs.nixlore.dev> <389520.patch.7fb1fdd4b483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389520#discussion_r1993915816
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyto/package.nix b/pkgs/by-name/ly/lyto/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "lyto"
> +  ];
> +
> +  meta = {
> +    description = "Automatic wireless ADB connection using QR codes";
> +    homepage = "https://github.com/eeriemyxi/lyto";

```suggestion
    homepage = "https://github.com/eeriemyxi/lyto";
    changelog = "https://github.com/eeriemyxi/lyto/releases/tag/v${version}";
```
