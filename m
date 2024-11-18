From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sydbox: 2.2.0 -> 3.28.3
Date: Mon, 18 Nov 2024 09:22:31 +0000
Message-ID: <356793.rc1846156367@nixpkgs.nixlore.dev>
In-Reply-To: <356793.patch.7d2908b81b65@nixpkgs.nixlore.dev>
References: <356793@nixpkgs.nixlore.dev> <356793.patch.7d2908b81b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356793#discussion_r1846156367
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
> @@ -1,77 +1,89 @@
> [...]
> +  };
> +
> +  meta = {
>      description = "seccomp-based application sandbox";
> -    license = licenses.gpl2Only;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ mvs ];
> +    homepage = "https://sydbox.exherbo.org/";

```suggestion
    homepage = "https://lib.rs/crates/syd";
```
`sydbox.exherbo.org` is dead. <https://sydbox.exherbolinux.org> redirects to <https://lib.rs/crates/syd>.

crates.io refers to <https://man.exherbolinux.org/> as home page, but I feel that the description at lib.rs might be more useful.
