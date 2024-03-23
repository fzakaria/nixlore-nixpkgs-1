From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahk_x11: init at 1.0.4
Date: Sat, 23 Mar 2024 00:11:24 +0000
Message-ID: <298173.rc1536429253@nixpkgs.nixlore.dev>
In-Reply-To: <298173.patch.12fae9cc4ddd@nixpkgs.nixlore.dev>
References: <298173@nixpkgs.nixlore.dev> <298173.patch.12fae9cc4ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298173#discussion_r1536429253
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    description = "AutoHotkey for X11";
> +    homepage = "https://phil294.github.io/AHK_X11";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ ulysseszhan ];
> +    platforms = platforms.linux;
> +    mainProgram = "ahk_x11";
> +  };
> +

```suggestion
```
