From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutovg: init at 1.0.0
Date: Thu, 17 Apr 2025 01:10:06 +0000
Message-ID: <398966.rc2048029486@nixpkgs.nixlore.dev>
In-Reply-To: <398966.patch.623ff0f88e7c@nixpkgs.nixlore.dev>
References: <398966@nixpkgs.nixlore.dev> <398966.patch.623ff0f88e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398966#discussion_r2048029486
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutovg/package.nix b/pkgs/by-name/pl/plutovg/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/sammycage/plutovg/";

```suggestion
    homepage = "https://github.com/sammycage/plutovg/";
    changelog = "https://github.com/sammycage/plutovg/releases/tag/v${finalAttrs.version}";
```
