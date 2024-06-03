From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dediprog-sf100: init at 1.14.20.x
Date: Mon, 03 Jun 2024 13:00:22 +0000
Message-ID: <316718.rc1624421091@nixpkgs.nixlore.dev>
In-Reply-To: <316718.rc1624358129@nixpkgs.nixlore.dev>
References: <316718@nixpkgs.nixlore.dev> <316718.rc1624358129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316718#discussion_r1624421091
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dediprog-sf100/package.nix b/pkgs/by-name/de/dediprog-sf100/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/DediProg
> +    install -Dm0755 ./dpcmd -t $out/bin
> +    install -Dm0644 ./ChipInfoDb.dedicfg -t $out/share/DediProg/ChipInfoDb.dedicfg

Adapted. Thanks for the suggestion!
