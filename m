From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dipc: init at 1.0.0
Date: Sun, 17 Mar 2024 18:21:32 +0000
Message-ID: <296404.rc1527579121@nixpkgs.nixlore.dev>
In-Reply-To: <296404.patch.265039b115dc@nixpkgs.nixlore.dev>
References: <296404@nixpkgs.nixlore.dev> <296404.patch.265039b115dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296404#discussion_r1527579121
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dipc/package.nix b/pkgs/by-name/di/dipc/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    homepage = "https://github.com/doprz/dipc";
> +    license = licenses.free;
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    mainProgram = "dipc";
> +  };
> +
> +
> +}

```suggestion
  };
}
```
