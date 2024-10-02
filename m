From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiary: init at 0.1.0
Date: Wed, 02 Oct 2024 10:15:25 +0000
Message-ID: <345894.rc1784255968@nixpkgs.nixlore.dev>
In-Reply-To: <345894.patch.0a89d2432afe@nixpkgs.nixlore.dev>
References: <345894@nixpkgs.nixlore.dev> <345894.patch.0a89d2432afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345894#discussion_r1784255968
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdiary/package.nix b/pkgs/by-name/rd/rdiary/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lonyelon";
> +    repo = "rdiary";
> +    rev = "v0.1.0";
> +    sha256 = "sha256-N6wyZdo3CL57DzzRx3Rc4iYwlUyrTYPJOaBLVKzSwUw=";
> +  };
> +
> +  cargoSha256 = "sha256-7pbBwyCvvZ+YVybKH8kGD2BId54q95iVMLOWu/K4rUU=";

```suggestion
  cargoHash = "sha256-7pbBwyCvvZ+YVybKH8kGD2BId54q95iVMLOWu/K4rUU=";
```
