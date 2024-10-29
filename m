From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geis: fix build
Date: Tue, 29 Oct 2024 14:33:16 +0000
Message-ID: <352096.rc1820926794@nixpkgs.nixlore.dev>
In-Reply-To: <352096.rc1820887447@nixpkgs.nixlore.dev>
References: <352096@nixpkgs.nixlore.dev> <352096.rc1820887447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352096#discussion_r1820926794
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geis/package.nix b/pkgs/by-name/ge/geis/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Library for input gesture recognition";
> +    homepage = "https://launchpad.net/geis";
> +    license = lib.licenses.gpl2;
> +    platforms = lib.platforms.linux;
> +  };

Multi program are here. 
![image](https://github.com/user-attachments/assets/06eb7bfc-68d8-4be0-b749-38d7742398d2)
