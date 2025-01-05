From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flex-launcher: init at 2.2
Date: Sun, 05 Jan 2025 19:01:13 +0000
Message-ID: <371212.rc1903323049@nixpkgs.nixlore.dev>
In-Reply-To: <371212.patch.5ecf371f8dad@nixpkgs.nixlore.dev>
References: <371212@nixpkgs.nixlore.dev> <371212.patch.5ecf371f8dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371212#discussion_r1903323049
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flex-launcher/package.nix b/pkgs/by-name/fl/flex-launcher/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    license = licenses.unlicense;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ MasterEvarior ];
> +    homepage = "https://complexlogic.github.io/flex-launcher/";
> +    changelog = "https://github.com/complexlogic/flex-launcher/blob/master/CHANGELOG";
> +    mainProgram = "flex-launcher";
> +  };
> +}

```suggestion
})
```
