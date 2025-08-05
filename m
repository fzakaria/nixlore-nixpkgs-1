From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equ: init at 1.2.5
Date: Tue, 05 Aug 2025 22:46:48 +0000
Message-ID: <401394.rc2255486276@nixpkgs.nixlore.dev>
In-Reply-To: <401394.patch.75e4d40485a9@nixpkgs.nixlore.dev>
References: <401394@nixpkgs.nixlore.dev> <401394.patch.75e4d40485a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401394#discussion_r2255486276
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equ/package.nix b/pkgs/by-name/eq/equ/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = {
> +    description = "Plain TeX math editor";
> +    homepage = "https://gitlab.com/cznic/equ";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ doronbehar ];
> +    mainProgram = "equ";
> +  };
> +}

```suggestion
})
```
