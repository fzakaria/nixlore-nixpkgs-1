From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8126: init at 10.014.01
Date: Sat, 25 Jan 2025 19:16:03 +0000
Message-ID: <376766.rc1929595880@nixpkgs.nixlore.dev>
In-Reply-To: <376766.patch.6853dcf3c8ac@nixpkgs.nixlore.dev>
References: <376766@nixpkgs.nixlore.dev> <376766.patch.6853dcf3c8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376766#discussion_r1929595880
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8126/default.nix b/pkgs/os-specific/linux/r8126/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  # This is a mirror. The original website[1] doesn't allow non-interactive
> +  # downloads.
> +  # [1] https://www.realtek.com/Download/List?cate_id=584
> +  src = fetchFromGitHub {
> +    owner = "openwrt";
> +    repo = "rtl8126";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
