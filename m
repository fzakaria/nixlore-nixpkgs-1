From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fretboard: init at 5.3
Date: Wed, 17 Jan 2024 19:02:02 +0000
Message-ID: <281570.rc1456328049@nixpkgs.nixlore.dev>
In-Reply-To: <281570.patch.e6a79e691c6e@nixpkgs.nixlore.dev>
References: <281570@nixpkgs.nixlore.dev> <281570.patch.e6a79e691c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281570#discussion_r1456328049
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fretboard/package.nix b/pkgs/by-name/fr/fretboard/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Look up guitar chords";
> +    homepage = "https://github.com/bragefuglseth/fretboard";
> +    changelog = "https://github.com/bragefuglseth/fretboard/releases/tag/v${version}";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ michaelgrahamevans ];
> +  };

```suggestion
    mainProgram = "fretboard";
  };
```
