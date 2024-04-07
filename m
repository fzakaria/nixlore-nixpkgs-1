From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemu: init at 3.3.1
Date: Sun, 07 Apr 2024 23:24:20 +0000
Message-ID: <302407.rc1555106890@nixpkgs.nixlore.dev>
In-Reply-To: <302407.patch.5005f0f0b29c@nixpkgs.nixlore.dev>
References: <302407@nixpkgs.nixlore.dev> <302407.patch.5005f0f0b29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302407#discussion_r1555106890
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemu/package.nix b/pkgs/by-name/ne/nemu/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = {
> +    description = "Ncurses UI for QEMU";
> +    homepage = "https://github.com/nemuTUI/nemu";
> +    license = lib.licenses.bsd2;
> +    mainProgram = "nemu";
> +    maintainers = with lib.maintainers; [ msanft ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.unix;
```
According to [this section](https://github.com/nemuTUI/nemu?tab=readme-ov-file#environment-requirements) of the README it can be used on a Linux/FreeBSD/MacOS host.
