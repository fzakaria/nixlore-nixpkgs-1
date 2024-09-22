From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Sun, 22 Sep 2024 22:01:50 +0000
Message-ID: <343618.rc1770644399@nixpkgs.nixlore.dev>
In-Reply-To: <343618.rc1770612380@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev> <343618.rc1770612380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#discussion_r1770644399
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.AppVersion=cli-v${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/{cli,ente-cli}

I added completion but it needed the executable to be `ente` as you suggested ;)
