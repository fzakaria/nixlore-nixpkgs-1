From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copycat: init at 001
Date: Fri, 06 Sep 2024 16:20:53 +0000
Message-ID: <340103.rc1747394590@nixpkgs.nixlore.dev>
In-Reply-To: <340103@nixpkgs.nixlore.dev>
References: <340103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340103#discussion_r1747394590
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/CopyCat/ccat.nix b/pkgs/tools/misc/CopyCat/ccat.nix
> @@ -0,0 +1,24 @@
> [...]
> +  cargoHash =
> +    "sha256-LYVhvq5l+PCZXW+elWi3zZFxLekgPn+plo4dybbLK9g="; # This hash may need to be updated
> +
> +  meta = with lib; {
> +    description = "A utility to copy project tree contents to clipboard";
> +    homepage = "https://github.com/DeeKahy/CopyCat";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.deekahy ];

```suggestion
  meta = {
    description = "Utility to copy project tree contents to clipboard";
    homepage = "https://github.com/DeeKahy/CopyCat";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.deekahy ];
    mainProgram = "ccat";
```
