From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forge-sparks: init at 0.2.0
Date: Wed, 17 Jan 2024 19:11:20 +0000
Message-ID: <281571.rc1456342911@nixpkgs.nixlore.dev>
In-Reply-To: <281571.patch.1f3db69386a3@nixpkgs.nixlore.dev>
References: <281571@nixpkgs.nixlore.dev> <281571.patch.1f3db69386a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281571#discussion_r1456342911
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forge-sparks/package.nix b/pkgs/by-name/fo/forge-sparks/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  meta = with lib; {
> +    description = "Get Git forges notifications";
> +    homepage = "https://github.com/rafaelmardojai/forge-sparks";
> +    changelog = "https://github.com/rafaelmardojai/forge-sparks/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ michaelgrahamevans ];
> +    platforms = platforms.linux;
> +  };

```suggestion
    mainProgram = "forge-sparks";
  };
```
