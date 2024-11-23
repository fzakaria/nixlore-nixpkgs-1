From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sat, 23 Nov 2024 13:51:48 +0000
Message-ID: <358316.rc1855198204@nixpkgs.nixlore.dev>
In-Reply-To: <358316.patch.caa61788635a@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.patch.caa61788635a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1855198204
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gocovsh/package.nix b/pkgs/by-name/go/gocovsh/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-X main.date=19700101T000000Z"
> +  ];
> +
> +  meta = {
> +    description = "Go Coverage in your terminal: a tool for exploring Go Coverage reports from the command line";
> +    homepage = "https://github.com/orlangure/gocovsh";
> +    changelog = "https://github.com/orlangure/gocovsh/releases";
> +    license = lib.licenses.gpl3Only;

:heavy_check_mark: They clarified `only` in release definition https://github.com/orlangure/gocovsh/blob/8880bc63283c13a1d630ce3817c7165a6c210d46/.goreleaser.yaml#L33
