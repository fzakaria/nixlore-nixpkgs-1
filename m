From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sydbox: 2.2.0 -> 3.28.3
Date: Tue, 19 Nov 2024 02:34:47 +0000
Message-ID: <356793.rc1847556185@nixpkgs.nixlore.dev>
In-Reply-To: <356793.rc1846156367@nixpkgs.nixlore.dev>
References: <356793@nixpkgs.nixlore.dev> <356793.rc1846156367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356793#discussion_r1847556185
X-GitHub-Login: getchoo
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

I think it would be best to just link to the repository if this page and the exherbolinux.org subdomain aren't real homepages, as the manpages and libs.rs are only documentation
