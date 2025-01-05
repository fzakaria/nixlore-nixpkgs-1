From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] smap: init at 0.1.12
Date: Sun, 05 Jan 2025 15:37:11 +0000
Message-ID: <371146.rc1903294561@nixpkgs.nixlore.dev>
In-Reply-To: <371146.patch.dfd39d53fd26@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev> <371146.patch.dfd39d53fd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146#discussion_r1903294561
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smap/package.nix b/pkgs/by-name/sm/smap/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A drop-in replacement for Nmap powered by shodan.io";

```suggestion
    description = "Drop-in replacement for Nmap powered by shodan.io";
```
