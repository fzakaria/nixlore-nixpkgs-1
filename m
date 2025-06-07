From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaomp: init at 0.4.2
Date: Sat, 07 Jun 2025 19:50:36 +0000
Message-ID: <414760.rc2134107685@nixpkgs.nixlore.dev>
In-Reply-To: <414760.patch.6c0dee3d65c4@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev> <414760.patch.6c0dee3d65c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760#discussion_r2134107685
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaomp/package.nix b/pkgs/by-name/mf/mfaomp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Multiple Files At Once Media Player";
> +    homepage = "https://github.com/Neurofibromin/mfaomp";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ neurofibromin ];
> +    #      platforms = [ "x86_64-linux" ];
> +    platforms = lib.platforms.linux;

```suggestion
  meta = {
    description = "Multiple Files At Once Media Player";
    homepage = "https://github.com/Neurofibromin/mfaomp";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ neurofibromin ];
    platforms = lib.platforms.linux;
```

Remove `with lib;` and commented out code.
