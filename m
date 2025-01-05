From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] smap: init at 0.1.12
Date: Sun, 05 Jan 2025 21:23:31 +0000
Message-ID: <371146.rc1903342081@nixpkgs.nixlore.dev>
In-Reply-To: <371146.rc1903294442@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev> <371146.rc1903294442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146#discussion_r1903342081
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smap/package.nix b/pkgs/by-name/sm/smap/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A drop-in replacement for Nmap powered by shodan.io";
> +    homepage = "https://github.com/s0md3v/Smap";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ ];

apparently, adding my handle to the maintainer section before being actually added too maintainer-list causes a nixpkgs-review to fail, so I commented out the section until my PR for maintainer-list would be merged.
Can you help getting https://github.com/NixOS/nixpkgs/pull/371230 merged?
