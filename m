From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] galaxy-buds-client: format
Date: Mon, 03 Feb 2025 12:23:46 +0000
Message-ID: <379078.rc1939290863@nixpkgs.nixlore.dev>
In-Reply-To: <379078.patch.9bc53e1f217c@nixpkgs.nixlore.dev>
References: <379078@nixpkgs.nixlore.dev> <379078.patch.9bc53e1f217c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379078#discussion_r1939290863
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galaxy-buds-client/package.nix b/pkgs/by-name/ga/galaxy-buds-client/package.nix
> @@ -64,12 +72,16 @@ buildDotnetModule rec {
> [...]
> +
> +  meta = {
>      description = "Unofficial Galaxy Buds Manager for Windows and Linux";
>      homepage = "https://github.com/ThePBone/GalaxyBudsClient";
> -    license = licenses.gpl3;
> -    maintainers = [ maintainers.icy-thought ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
