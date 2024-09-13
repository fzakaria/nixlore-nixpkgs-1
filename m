From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Fri, 13 Sep 2024 09:19:51 +0000
Message-ID: <338351.rc1758508156@nixpkgs.nixlore.dev>
In-Reply-To: <338351.patch.6b57adbbea01@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev> <338351.patch.6b57adbbea01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#discussion_r1758508156
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "winbox";
> +  version = "4.0beta4";
> +
> +  src = fetchurl {
> +    name = "WinBox_Linux-${finalAttrs.version}.zip";
> +    url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/WinBox_Linux.zip";
> +    hash = "sha256-MidU5AORZH0NH00jQaoXs2Jk9i5W+iXWCPgRK9QnW6E=";

```suggestion
    hash = "sha256-PCb1jQDzSblYdf+avK/IYQeYgD19Jx8/Kwdg9/EgxNs=";
```
