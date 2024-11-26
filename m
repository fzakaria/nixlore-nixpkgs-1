From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Tue, 26 Nov 2024 07:13:47 +0000
Message-ID: <358647.rc1857931556@nixpkgs.nixlore.dev>
In-Reply-To: <358647.patch.080c074f53ce@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.patch.080c074f53ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1857931556
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastapi-dls/package.nix b/pkgs/by-name/fa/fastapi-dls/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://git.collinwebdesigns.de/oscar.krause/fastapi-dls";
> +    license = licenses.unfree;
> +    description = "Minimal Delegated License Service (DLS)";
> +    mainProgram = "fastapi-dls";
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ MakiseKurisu ];

```suggestion
  meta = {
    description = "Minimal Delegated License Service (DLS)";
    homepage = "https://git.collinwebdesigns.de/oscar.krause/fastapi-dls";
    license = lib.licenses.unfree;
    mainProgram = "fastapi-dls";
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ MakiseKurisu ];
```
