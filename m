From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Sun, 25 Aug 2024 14:12:29 +0000
Message-ID: <335998.rc1730367187@nixpkgs.nixlore.dev>
In-Reply-To: <335998.rc1730270680@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev> <335998.rc1730270680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#discussion_r1730367187
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,66 +1,103 @@
> [...]
> +    src
> +    version
> +    meta
> +    ;
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook3
> +  ];

enable wrapGAppsHook3: 
![image](https://github.com/user-attachments/assets/2fa33173-78f5-4e0f-b923-c021ff5c6db3)

disable:
![image](https://github.com/user-attachments/assets/d4d81c37-601c-4788-8155-5d6ff15c6759)
