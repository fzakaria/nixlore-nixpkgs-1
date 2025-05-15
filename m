From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixiefairy: init at 0.2.5
Date: Thu, 15 May 2025 22:13:14 +0000
Message-ID: <407446.rc2092029201@nixpkgs.nixlore.dev>
In-Reply-To: <407446.patch.15ad3c6d11e6@nixpkgs.nixlore.dev>
References: <407446@nixpkgs.nixlore.dev> <407446.patch.15ad3c6d11e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407446#discussion_r2092029201
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixiefairy/package.nix b/pkgs/by-name/pi/pixiefairy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "pixiefairy";
> +  version = "0.2.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "xhalo32";
> +    repo = "pixiefairy";
> +    rev = "e5cd76af9d92dfb6db9adedd4dc58f9772785fe7";

```suggestion
   tag = "v${version}";
```
since you have tags in your fork
