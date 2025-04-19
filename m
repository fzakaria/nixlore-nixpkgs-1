From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juliaup: init at v1.17.13
Date: Sat, 19 Apr 2025 10:48:39 +0000
Message-ID: <399988.rc2051451493@nixpkgs.nixlore.dev>
In-Reply-To: <399988.rc2051449849@nixpkgs.nixlore.dev>
References: <399988@nixpkgs.nixlore.dev> <399988.rc2051449849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399988#discussion_r2051451493
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juliaup/package.nix b/pkgs/by-name/ju/juliaup/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Julia installer and version multiplexer";
> +    homepage = "https://github.com/JuliaLang/juliaup";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ reubenj ];
> +  };

Although the README accents `juliaup` the most, so prolly
```suggestion
  meta = {
    description = "Julia installer and version multiplexer";
    homepage = "https://github.com/JuliaLang/juliaup";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ reubenj ];
    mainProgram = "juliaup";
  };
```
