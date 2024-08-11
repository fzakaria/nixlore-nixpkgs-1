From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Sun, 11 Aug 2024 11:07:41 +0000
Message-ID: <332501.rc1712962962@nixpkgs.nixlore.dev>
In-Reply-To: <332501.rc1709506527@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.rc1709506527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1712962962
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D $src $out/bin/sysdig-cli-scanner
> +
> +    wrapProgram $out/bin/sysdig-cli-scanner \
> +      --add-flags --dbpath="/tmp/sysdig-cli-scanner/"

That one works! I am commiting it now, thanks for the suggestion!
