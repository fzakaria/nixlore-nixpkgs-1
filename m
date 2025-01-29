From: "jjtt" <jjtt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfv: init at 3.1.0
Date: Wed, 29 Jan 2025 19:02:05 +0000
Message-ID: <356778.rc1934427871@nixpkgs.nixlore.dev>
In-Reply-To: <356778.rc1934415371@nixpkgs.nixlore.dev>
References: <356778@nixpkgs.nixlore.dev> <356778.rc1934415371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356778#discussion_r1934427871
X-GitHub-Login: jjtt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfv/package.nix b/pkgs/by-name/cf/cfv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +  ];
> +
> +  checkPhase = [
> +    "cd test && ulimit -n 4096 && python3 test.py"
> +  ];

More readable this way (although I don't know what `preCheck` and `postCheck` do, but they sound useful :)

Amended the commit.
