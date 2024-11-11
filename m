From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testkube: init at 2.1.56
Date: Mon, 11 Nov 2024 02:40:11 +0000
Message-ID: <353751.rc1835890422@nixpkgs.nixlore.dev>
In-Reply-To: <353751.rc1835564357@nixpkgs.nixlore.dev>
References: <353751@nixpkgs.nixlore.dev> <353751.rc1835564357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353751#discussion_r1835890422
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-X main.builtBy=nixpkgs"
> +    "-X main.commit=v${version}"
> +    "-X main.date=1970-01-01-00:00:01"
> +  ];
> +
> +  doCheck = false;
> +  subPackages = [ "cmd/kubectl-testkube" ];
> +

Could you try https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion?
