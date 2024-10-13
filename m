From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-wallpapers: init at 0-unstable-2024-09-27
Date: Sun, 13 Oct 2024 02:34:03 +0000
Message-ID: <348146.rc1797956389@nixpkgs.nixlore.dev>
In-Reply-To: <348146.patch.489ccd84df43@nixpkgs.nixlore.dev>
References: <348146@nixpkgs.nixlore.dev> <348146.patch.489ccd84df43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348146#discussion_r1797956389
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    homepage = "https://github.com/pop-os/cosmic-wallpapers";
> +    license = with lib.licenses; [
> +      cc-by-sa-40
> +      cc-by-40
> +      publicDomain
> +    ];
> +    maintainers = with lib.maintainers; [
> +      lilyinstarlight

```suggestion
```
