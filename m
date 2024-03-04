From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Mon, 04 Mar 2024 20:37:30 +0000
Message-ID: <278108.rc1511761771@nixpkgs.nixlore.dev>
In-Reply-To: <278108.rc1440504284@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.rc1440504284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1511761771
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +      --add-needed libSM.so.6 \
> +      --add-needed libX11.so.6 \
> +      --add-needed libXcursor.so.1 \
> +      "$out/lib/lunacy/Lunacy"
> +
> +    patchelf \
> +      --replace-needed liblttng-ust.so.0 liblttng-ust.so \
> +      $out/lib/lunacy/libcoreclrtraceptprovider.so

@doronbehar , added a comment. This patch is also done manually in other packages such as `ms-vscode.cpptools` VS code extension, `aws-workspaces`
