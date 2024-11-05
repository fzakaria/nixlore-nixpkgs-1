From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Tue, 05 Nov 2024 14:49:24 +0000
Message-ID: <294622.rc1829491281@nixpkgs.nixlore.dev>
In-Reply-To: <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1829491281
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "The Serious Interactive Astronomical Software Ephemeris";
> +    mainProgram = "xephem";
> +    homepage = "https://xephem.github.io/XEphem/Site/xephem.html";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ EstebanMacanek ];
> +    platforms = platforms.unix;

```suggestion
  meta = {
    description = "The Serious Interactive Astronomical Software Ephemeris";
    mainProgram = "xephem";
    homepage = "https://xephem.github.io/XEphem/Site/xephem.html";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ EstebanMacanek ];
    platforms = lib.platforms.unix;
```
