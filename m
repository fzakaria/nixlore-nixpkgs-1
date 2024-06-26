From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopeed: init at 1.5.7
Date: Wed, 26 Jun 2024 02:14:29 +0000
Message-ID: <322431.rc1653833641@nixpkgs.nixlore.dev>
In-Reply-To: <322431.patch.522265e23713@nixpkgs.nixlore.dev>
References: <322431@nixpkgs.nixlore.dev> <322431.patch.522265e23713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322431#discussion_r1653833641
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      and supports all platforms. It is also a highly customizable that supports implementing more features through
> +      integration with APIs or installation and development of extensions.
> +    '';
> +    maintainers = with lib.maintainers; [ ByteSudoer ];
> +    license = with lib.licenses; [ gpl3Only ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "gopeed";
> +  };

```suggestion
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
```
