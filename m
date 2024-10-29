From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theattyr: init at 0.1.10
Date: Tue, 29 Oct 2024 07:44:24 +0000
Message-ID: <349329.rc1820280673@nixpkgs.nixlore.dev>
In-Reply-To: <349329.patch.eed65820f54c@nixpkgs.nixlore.dev>
References: <349329@nixpkgs.nixlore.dev> <349329.patch.eed65820f54c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349329#discussion_r1820280673
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theattyr/package.nix b/pkgs/by-name/th/theattyr/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-LwJW1WTUa0iz4PeDOMmRr6H0XLhWOn9b4W3SUR+SHyc=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A terminal theater for playing VT100 art and animations";

```suggestion
    description = "Terminal theater for playing VT100 art and animations";
```
