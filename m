From: "km-clay" <km-clay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.0.0
Date: Tue, 15 Oct 2024 03:43:54 +0000
Message-ID: <348639.rc1800406200@nixpkgs.nixlore.dev>
In-Reply-To: <348639.rc1800232784@nixpkgs.nixlore.dev>
References: <348639@nixpkgs.nixlore.dev> <348639.rc1800232784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348639#discussion_r1800406200
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cy/package.nix b/pkgs/by-name/cy/cy/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    export GOCACHE=$PWD/.cache/go-build
> +    export GOPATH=$PWD
> +    go install ./cmd/cy/
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -v $GOPATH/bin/cy $out/bin/

included these changes, thanks for the feedback
