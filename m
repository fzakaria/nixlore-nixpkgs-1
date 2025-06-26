From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minhtml: init 0.16.4
Date: Thu, 26 Jun 2025 23:19:03 +0000
Message-ID: <419273.rc2170239894@nixpkgs.nixlore.dev>
In-Reply-To: <419273.patch.987d1657a834@nixpkgs.nixlore.dev>
References: <419273@nixpkgs.nixlore.dev> <419273.patch.987d1657a834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419273#discussion_r2170239894
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minhtml/package.nix b/pkgs/by-name/mi/minhtml/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = {
> +    description = "Minifier for HTML, JavaScript, and CSS";
> +    mainProgram = "minhtml";
> +    homepage = "https://github.com/wilsonzlin/minify-html";
> +    changelog = "https://github.com/wilsonzlin/minify-html/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.tye-exe ];

```suggestion
    maintainers = with lib.maintainers; [ tye-exe ];
```
I Would prefer doing this instead, like in most packages. I don't think this is blocking thought. 

generally LGTM
