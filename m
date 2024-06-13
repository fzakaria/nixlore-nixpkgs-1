From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impala: init at 0.1.1
Date: Thu, 13 Jun 2024 22:04:32 +0000
Message-ID: <319553.rc1638996628@nixpkgs.nixlore.dev>
In-Reply-To: <319553.patch.5d195c6c2dc9@nixpkgs.nixlore.dev>
References: <319553@nixpkgs.nixlore.dev> <319553.patch.5d195c6c2dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319553#discussion_r1638996628
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/impala/package.nix b/pkgs/by-name/im/impala/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoHash = "sha256-IV1ftsRyM0CUlQMVmLip1FiqnouT5TsKASpF/KLARqY=";
> +
> +  meta = with lib; {
> +    description = "TUI for managing wifi";
> +    homepage = "https://github.com/pythops/impala";
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.nydragon ];

```suggestion
    license = lib.licenses.gpl3Only;
    maintainers = [ lib.maintainers.nydragon ];
```
