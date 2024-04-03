From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: init at 2.1.0
Date: Wed, 03 Apr 2024 19:40:19 +0000
Message-ID: <296350.rc1550346304@nixpkgs.nixlore.dev>
In-Reply-To: <296350.patch.868e93937c74@nixpkgs.nixlore.dev>
References: <296350@nixpkgs.nixlore.dev> <296350.patch.868e93937c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296350#discussion_r1550346304
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    command = "komac --version";
> +  };
> +
> +  meta = with lib; {
> +    description = "The Community Manifest Creator for WinGet";
> +    homepage = "https://github.com/russellbanks/Komac";
> +    changelog = "https://github.com/russellbanks/Komac/releases/tag/${src.rev}";
> +    license = licenses.gpl3;

https://github.com/russellbanks/Komac?tab=readme-ov-file#license


```suggestion
    license = licenses.gpl3Plus;
```

Don't use `licenses.gpl3`
