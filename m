From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: init at 0.6.2
Date: Wed, 06 Nov 2024 10:29:13 +0000
Message-ID: <345444.rc1830760791@nixpkgs.nixlore.dev>
In-Reply-To: <345444.rc1830743923@nixpkgs.nixlore.dev>
References: <345444@nixpkgs.nixlore.dev> <345444.rc1830743923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345444#discussion_r1830760791
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  preBuild = ''
> +    mkdir -p site/dist
> +    cp -r ${webui}/* site/dist
> +  '';
> +
> +  postInstall = ''
> +    find $out/bin -exec mv {} beszel-{} \;

@Aleksanaa  
![image](https://github.com/user-attachments/assets/d5ce5f12-3b13-47b6-a1ef-0ddf8ff01e05)
