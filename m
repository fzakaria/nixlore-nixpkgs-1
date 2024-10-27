From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dry: init at 0.11.2
Date: Sun, 27 Oct 2024 09:32:08 +0000
Message-ID: <351578.rc1818022529@nixpkgs.nixlore.dev>
In-Reply-To: <351578.patch.f5d1d1ddfd25@nixpkgs.nixlore.dev>
References: <351578@nixpkgs.nixlore.dev> <351578.patch.f5d1d1ddfd25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351578#discussion_r1818022529
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dry/package.nix b/pkgs/by-name/dr/dry/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "dry";
> +  version = "0.11.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "moncho";
> +    repo = pname;

```suggestion
    repo = "dry";
```
