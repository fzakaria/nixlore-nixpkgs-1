From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfetch: init at 8.1.0
Date: Sun, 24 Mar 2024 08:46:43 +0000
Message-ID: <298517.rc1536768473@nixpkgs.nixlore.dev>
In-Reply-To: <298517.patch.2d682158688e@nixpkgs.nixlore.dev>
References: <298517@nixpkgs.nixlore.dev> <298517.patch.2d682158688e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298517#discussion_r1536768473
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdfetch/package.nix b/pkgs/by-name/ne/nerdfetch/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = with lib;{
> +    description = "A POSIX *nix (Linux, macOS, Android, *BSD, etc) fetch script using Nerdfonts";
> +    homepage = "https://codeberg.org/thatonecalculator/nerdfetch";
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    license = licenses.mit;
> +    mainProgram = "nerdfetch";
> +  };
> +}

See above regarding switch to finalAttrs
```suggestion
})
```
