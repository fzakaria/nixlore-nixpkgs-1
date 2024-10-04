From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Fri, 04 Oct 2024 17:58:44 +0000
Message-ID: <341598.rc1788097140@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1788097140
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "Pi-Hole clone written in rust using hickory-dns/trust-dns";
> +    homepage = "https://github.com/LuckyTurtleDev/crab-hole";
> +    license = lib.licenses.agpl3Plus;
> +    mainProgram = "crab-hole";
> +    maintainers = [
> +      lib.maintainers.NiklasVousten
> +    ];
> +    platforms = lib.platforms.all;

Doesn't build on macOS right now, could be fixed later if it's actually supported.
```suggestion
    platforms = lib.platforms.linux;
```
