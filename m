From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Tue, 16 Jul 2024 04:19:31 +0000
Message-ID: <323958.rc1678734710@nixpkgs.nixlore.dev>
In-Reply-To: <323958.r2179177535@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.r2179177535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1678734710
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib-bin/package.nix b/pkgs/by-name/pa/paperlib-bin/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    inherit pname version src;
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Future-Scholars/paperlib?tab=readme-ov-file";
> +    description = "Open-source academic paper management tool";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ByteSudoer ];

```suggestion
    maintainers = with lib.maintainers; [ ByteSudoer ];
```
