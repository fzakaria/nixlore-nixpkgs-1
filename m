From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Fri, 01 Nov 2024 22:27:53 +0000
Message-ID: <316266.rc1826346343@nixpkgs.nixlore.dev>
In-Reply-To: <316266.patch.e05745ad5fec@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.patch.e05745ad5fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1826346343
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +    '';
> +    license = lib.licenses.mit;
> +    mainProgram = "supercell-wx";
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ aware70 ];
> +  };
> +
> +  CXXFLAGS = "-Wno-error=restrict -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations";

```suggestion
  env.CXXFLAGS = "-Wno-error=restrict -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations";
```
