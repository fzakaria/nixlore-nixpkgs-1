From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nanonote: init at 1.4.1
Date: Fri, 23 Feb 2024 17:38:34 +0000
Message-ID: <282307.rc1500982073@nixpkgs.nixlore.dev>
In-Reply-To: <282307.patch.718242b69167@nixpkgs.nixlore.dev>
References: <282307@nixpkgs.nixlore.dev> <282307.patch.718242b69167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282307#discussion_r1500982073
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/nanonote/default.nix b/pkgs/applications/office/nanonote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = {
> +    description = "A minimalist note taking application";
> +    downloadPage = "https://github.com/agateau/nanonote";
> +    homepage = "https://github.com/agateau/nanonote";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ morgenkaff ];
> +    platforms = lib.platforms.all;

```suggestion
```
that's implicit so we don't need to specify it
