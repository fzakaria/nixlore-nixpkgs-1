From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smfh: init at 1.1
Date: Sat, 14 Jun 2025 16:21:31 +0000
Message-ID: <416664.rc2147015581@nixpkgs.nixlore.dev>
In-Reply-To: <416664.patch.5fe092dd1efd@nixpkgs.nixlore.dev>
References: <416664@nixpkgs.nixlore.dev> <416664.patch.5fe092dd1efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416664#discussion_r2147015581
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smfh/package.nix b/pkgs/by-name/sm/smfh/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-/9Ww10kYopxfCNNnNDwENTubs7Wzqlw+O6PJAHNOYQw=";
> +  };
> +
> +  cargoHash = "sha256-MpqbmhjNsE1krs7g3zWSXGxzb4G/A+cz/zxD2Jk2HC8=";
> +
> +  meta = {
> +    description = "Sleek Manifest File Handler";
> +    homepage = "https://github.com/Gerg-L/smfh";

```suggestion
    homepage = "https://github.com/feel-co/smfh";
```
