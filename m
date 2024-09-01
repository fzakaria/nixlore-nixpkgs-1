From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watchyourlan: init at 2.0.4
Date: Sun, 01 Sep 2024 20:29:46 +0000
Message-ID: <338842.rc1740189469@nixpkgs.nixlore.dev>
In-Reply-To: <338842.patch.4cf5ec3046b4@nixpkgs.nixlore.dev>
References: <338842@nixpkgs.nixlore.dev> <338842.patch.4cf5ec3046b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338842#discussion_r1740189469
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchyourlan/package.nix b/pkgs/by-name/wa/watchyourlan/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "WatchYourLAN";
> +    rev = version;
> +    hash = "sha256-Z4UitJKWZXGypNJ737DQNGuyDXIbyT7a1wOSc6N2s1k=";
> +
> +    meta = {
> +      description = "Lightweight network IP scanner with web GUI";
> +      homepage = "https://github.com/aceberg/WatchYourLAN";
> +      licence = lib.licenses.mit;

```suggestion
      license = lib.licenses.mit;
```
