From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyto: init at 0.2.2
Date: Thu, 13 Mar 2025 16:36:59 +0000
Message-ID: <389520.rc1993916610@nixpkgs.nixlore.dev>
In-Reply-To: <389520.patch.854860f78170@nixpkgs.nixlore.dev>
References: <389520@nixpkgs.nixlore.dev> <389520.patch.854860f78170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389520#discussion_r1993916610
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sixel/default.nix b/pkgs/development/python-modules/sixel/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "sixel"
> +  ];
> +
> +  meta = {
> +    description = "Display images in the terminal";
> +    homepage = "https://github.com/lubosz/python-sixel";

```suggestion
    homepage = "https://github.com/lubosz/python-sixel";
    changelog = "https://github.com/lubosz/python-sixel/releases/tag/${version}";
```
