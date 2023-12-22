From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at 0.14.171
Date: Fri, 22 Dec 2023 12:18:52 +0000
Message-ID: <275556.rc1435009877@nixpkgs.nixlore.dev>
In-Reply-To: <275556.rc1434986451@nixpkgs.nixlore.dev>
References: <275556@nixpkgs.nixlore.dev> <275556.rc1434986451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275556#discussion_r1435009877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = tigerbeetle;
> +      command = "tigerbeetle version";
> +    };
> +    updateScript = nix-update-script { };

thx. verified `nix-shell maintainers/scripts/update.nix --argstr path tigerbeetle` only works with updateScript set -- must've misremembered.  on a related note, a new version of tigerbeetle was released.
