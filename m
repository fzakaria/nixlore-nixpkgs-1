From: "wwmoraes" <wwmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goutline: init at 1.0.1
Date: Sun, 15 Sep 2024 13:38:41 +0000
Message-ID: <334258.rc1760050084@nixpkgs.nixlore.dev>
In-Reply-To: <334258.rc1723907513@nixpkgs.nixlore.dev>
References: <334258@nixpkgs.nixlore.dev> <334258.rc1723907513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334258#discussion_r1760050084
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goutline/package.nix b/pkgs/by-name/go/goutline/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-YZM+pQobuFGlxX+t1rgiM8JMc4n1AWveQr0W3LE9yPc=";
> +    postFetch = ''
> +      export GOCACHE=$TMPDIR/go-build
> +      export GOPATH=$TMPDIR/go
> +      export GOMODCACHE=$TMPDIR/go/pkg/mod
> +      cd $out
> +      ${pkgs.go}/bin/go mod init github.com/1pkg/goutline
> +      ${pkgs.go}/bin/go mod tidy

Thank you, fixed!
