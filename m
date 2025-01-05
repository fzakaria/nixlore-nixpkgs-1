From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] smap: init at 0.1.12
Date: Sun, 05 Jan 2025 20:14:13 +0000
Message-ID: <371146.rc1903332755@nixpkgs.nixlore.dev>
In-Reply-To: <371146.rc1903294442@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev> <371146.rc1903294442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146#discussion_r1903332755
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

I've created a PR to add myself to the maintainers list and added my username to the maintainers section. thanks for  your help.  I hope I did it currectly...
