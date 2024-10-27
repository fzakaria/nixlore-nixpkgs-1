From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lora: init at v3.005
Date: Sun, 27 Oct 2024 21:02:00 +0000
Message-ID: <350536.rc1818181922@nixpkgs.nixlore.dev>
In-Reply-To: <350536.patch.ffdf1ac76d44@nixpkgs.nixlore.dev>
References: <350536@nixpkgs.nixlore.dev> <350536.patch.ffdf1ac76d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350536#discussion_r1818181922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lora/package.nix b/pkgs/by-name/lo/lora/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "lora";
> +  version = "v3.005";
> +
> +  src = fetchFromGitHub {
> +    owner = "cyrealtype";
> +    rev = version;
> +    repo = "lora";

```suggestion
    owner = "cyrealtype";
    repo = "lora";
    rev = version;
```
