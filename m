From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-env-json: init at 0.9.1
Date: Sat, 23 Nov 2024 12:35:21 +0000
Message-ID: <358140.rc1855186429@nixpkgs.nixlore.dev>
In-Reply-To: <358140.rc1855178070@nixpkgs.nixlore.dev>
References: <358140@nixpkgs.nixlore.dev> <358140.rc1855178070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358140#discussion_r1855186429
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-env-json/package.nix b/pkgs/by-name/ba/bash-env-json/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mkdir -p $out/bin
> +    cp bash-env-json $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/bash-env-json --set PATH ${

Ok, done
