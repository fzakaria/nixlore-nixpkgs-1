From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netop: init at 0.1.4
Date: Tue, 02 Jan 2024 21:21:47 +0000
Message-ID: <278344.rc1439877342@nixpkgs.nixlore.dev>
In-Reply-To: <278344.patch.c1a73c1082d9@nixpkgs.nixlore.dev>
References: <278344@nixpkgs.nixlore.dev> <278344.patch.c1a73c1082d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278344#discussion_r1439877342
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netop/package.nix b/pkgs/by-name/ne/netop/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    description = "A network monitor using bpf";
> +    homepage = "https://github.com/ZingerLittleBee/netop";
> +    changelog = "https://github.com/ZingerLittleBee/netop/raw/v${version}/CHANGELOG.md";
> +    platforms = platforms.linux;
> +    mainProgram = "netop";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.marcusramberg ];
> +  };

Could you please sort attributes alphabetically?
