From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Thu, 04 Apr 2024 09:57:17 +0000
Message-ID: <299451.rc1551369017@nixpkgs.nixlore.dev>
In-Reply-To: <299451.patch.6805bd7bb0f1@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev> <299451.patch.6805bd7bb0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#discussion_r1551369017
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsun/package.nix b/pkgs/by-name/up/upsun/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -pr upsun $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/platformsh/cli";
> +    description = "The unified tool for managing your Upsun services from the command line.";

```suggestion
    description = "The unified tool for managing your Upsun services from the command line";
```
