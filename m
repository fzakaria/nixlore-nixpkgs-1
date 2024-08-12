From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Mon, 12 Aug 2024 12:11:02 +0000
Message-ID: <333700.rc1713639384@nixpkgs.nixlore.dev>
In-Reply-To: <333700.patch.5889366f368e@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.patch.5889366f368e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1713639384
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/keshavbhatt/whatsie";
> +    description = "Feature rich WhatsApp Client for Desktop Linux";
> +    license = lib.licenses.mit;
> +    mainProgram = "whatsie";
> +    maintainers = with lib.maintainers; [ ajgon ];
> +    platforms = [ "x86_64-linux" ];

Is there anything besides "I don't have an ARM machine to test" preventing this to be
```suggestion
    platforms = lib.platforms.linux;
```

?
