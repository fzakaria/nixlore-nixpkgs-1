From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] show-midi: init at 0.8.0
Date: Sun, 31 Dec 2023 14:28:02 +0000
Message-ID: <277901.rc1438892025@nixpkgs.nixlore.dev>
In-Reply-To: <277901.patch.2fda1c969d6f@nixpkgs.nixlore.dev>
References: <277901@nixpkgs.nixlore.dev> <277901.patch.2fda1c969d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277901#discussion_r1438892025
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/show-midi/package.nix b/pkgs/by-name/sh/show-midi/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    libXcursor
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  makeFlags = [
> +    "-C"
> +    "Builds/LinuxMakefile"

```suggestion
    "-C"  "Builds/LinuxMakefile"
```

P.S.: can't you try to set `makefile = Builds/LinuxMakefile`?
