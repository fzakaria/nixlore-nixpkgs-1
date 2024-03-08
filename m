From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nibtools: init at unstable-2024-02-22
Date: Fri, 08 Mar 2024 20:39:27 +0000
Message-ID: <291564.rc1518269235@nixpkgs.nixlore.dev>
In-Reply-To: <291564.patch.6368a5e1afc9@nixpkgs.nixlore.dev>
References: <291564@nixpkgs.nixlore.dev> <291564.patch.6368a5e1afc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291564#discussion_r1518269235
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nibtools/package.nix b/pkgs/by-name/ni/nibtools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Git mirror of nibtools (https://c64preservation.com/dp.php?pg=nibtools";
> +    homepage = "https://github.com/OpenCBM/nibtools/";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    mainProgram = "nibtools";

```suggestion
```

multi-binary packages should generally not set mainProgram, and nibtools is not the name of an executable as far as i can tell.
