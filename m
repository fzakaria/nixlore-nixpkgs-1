From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdfried: init at 0.12.1
Date: Fri, 23 May 2025 14:19:12 +0000
Message-ID: <410180.rc2104700496@nixpkgs.nixlore.dev>
In-Reply-To: <410180.patch.e0d3828e91f7@nixpkgs.nixlore.dev>
References: <410180@nixpkgs.nixlore.dev> <410180.patch.e0d3828e91f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410180#discussion_r2104700496
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdfried/package.nix b/pkgs/by-name/md/mdfried/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      command = "mdfried --version";
> +    };
> +  };
> +
> +  meta = {
> +    description = "A markdown viewer TUI for the terminal, with big text and image rendering";
> +    homepage = "https://github.com/benjajaja/mdfried";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```

https://github.com/benjajaja/mdfried/blob/d552cbaa4ba6b73091871b549fbc5b39552ec95f/Cargo.toml#L13

`gpl3` is deprecated in favor of `gpl3Only` or `gpl3Plus`
