From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Tue, 15 Oct 2024 20:21:40 +0000
Message-ID: <348821.rc1801863004@nixpkgs.nixlore.dev>
In-Reply-To: <348821.patch.a97965860486@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev> <348821.patch.a97965860486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#discussion_r1801863004
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    description = "";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ cholli ];
> +    platforms = lib.platforms.linux;
> +    mainProgram = "msedgedriver";
> +  };
> +}

Closing parenthesis for `finalAttrs`
```suggestion
})
```
