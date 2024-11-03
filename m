From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnss_nis: init at 3.2
Date: Sun, 03 Nov 2024 18:01:26 +0000
Message-ID: <341870.rc1827034431@nixpkgs.nixlore.dev>
In-Reply-To: <341870.patch.e3f4aae37e1d@nixpkgs.nixlore.dev>
References: <341870@nixpkgs.nixlore.dev> <341870.patch.e3f4aae37e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341870#discussion_r1827034431
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnss_nis/package.nix b/pkgs/by-name/li/libnss_nis/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    libxcrypt
> +    libnsl
> +    libtirpc
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "thkukuk";
> +    repo = pname;

```suggestion
    repo = "libnss_nis";
```
