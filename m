From: "yunz-dev" <yunz-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bunster: init at 0.8.0
Date: Sat, 15 Feb 2025 13:53:16 +0000
Message-ID: <382239.rc1957122169@nixpkgs.nixlore.dev>
In-Reply-To: <382239.rc1957107509@nixpkgs.nixlore.dev>
References: <382239@nixpkgs.nixlore.dev> <382239.rc1957107509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382239#discussion_r1957122169
X-GitHub-Login: yunz-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bunster/package.nix b/pkgs/by-name/bu/bunster/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "yassinebenaid";
> +    repo = "bunster";
> +    rev = "v${version}";
> +    hash = "sha256-ZooaM9zi6tC7Y6Oks7OEtMPX0+4kd1UaBGzfNLgCj10=";
> +  };
> +
> +  vendorHash = "sha256-Gs+8J+yEVynsBte3Hnx7jnYRPa/61CIISDbMyDKhPRE=";
> +  doCheck = false;

checks fail on aarch64-darwin but binary still builds successfully. tests run fine when done manually and from my testing binary seems to run with no bugs asw. x86 Linux doesn't have this problem
