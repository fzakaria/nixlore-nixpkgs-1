From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nanonote: init at 1.4.1
Date: Fri, 23 Feb 2024 17:38:11 +0000
Message-ID: <282307.rc1500981754@nixpkgs.nixlore.dev>
In-Reply-To: <282307.patch.718242b69167@nixpkgs.nixlore.dev>
References: <282307@nixpkgs.nixlore.dev> <282307.patch.718242b69167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282307#discussion_r1500981754
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/nanonote/default.nix b/pkgs/applications/office/nanonote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  installPhase = ''
> +    make install PREFIX=$out
> +  '';
> +
> +  meta = {
> +    description = "A minimalist note taking application";
> +    downloadPage = "https://github.com/agateau/nanonote";

```suggestion
    downloadPage = "https://github.com/agateau/nanonote/releases/tag/${finalAttrs.version}";
```
