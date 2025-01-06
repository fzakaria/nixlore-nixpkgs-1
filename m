From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quran-companion: init at 1.3.2
Date: Mon, 06 Jan 2025 18:12:08 +0000
Message-ID: <369912.rc1904478881@nixpkgs.nixlore.dev>
In-Reply-To: <369912.r2532701157@nixpkgs.nixlore.dev>
References: <369912@nixpkgs.nixlore.dev> <369912.r2532701157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369912#discussion_r1904478881
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quran-companion/default.nix b/pkgs/applications/misc/quran-companion/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    '';
> +    homepage = "https://0xzer0x.github.io/projects/quran-companion/";
> +    license = lib.licenses.free;
> +    mainProgram = "quran-companion";
> +    maintainers = with lib.maintainers; [ MostafaKhaled ];
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
})
```
