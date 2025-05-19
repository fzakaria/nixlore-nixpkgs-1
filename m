From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add sxwm window manager as a new package
Date: Mon, 19 May 2025 12:47:57 +0000
Message-ID: <408696.rc2095637250@nixpkgs.nixlore.dev>
In-Reply-To: <408696.patch.81c5a3493250@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev> <408696.patch.81c5a3493250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696#discussion_r2095637250
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/uint23/sxwm";
> +    description = "Minimal. Fast. Configurable. Tiling Window Manager for X11";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.Xano-verse ];
> +    platforms = platforms.unix;
> +  };
> +}

```suggestion
})
```
