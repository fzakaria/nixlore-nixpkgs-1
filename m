From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfetch: init at 8.1.0
Date: Sun, 24 Mar 2024 15:41:45 +0000
Message-ID: <298517.rc1536845227@nixpkgs.nixlore.dev>
In-Reply-To: <298517.patch.2d682158688e@nixpkgs.nixlore.dev>
References: <298517@nixpkgs.nixlore.dev> <298517.patch.2d682158688e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298517#discussion_r1536845227
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdfetch/package.nix b/pkgs/by-name/ne/nerdfetch/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  meta = with lib;{
> +    description = "A POSIX *nix (Linux, macOS, Android, *BSD, etc) fetch script using Nerdfonts";
> +    homepage = "https://codeberg.org/thatonecalculator/nerdfetch";
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    license = licenses.mit;
> +    mainProgram = "nerdfetch";

```suggestion
    mainProgram = "nerdfetch";
    platforms = platforms.unix;
```

https://github.com/ThatOneCalculator/NerdFetch?tab=readme-ov-file#dependencies
