From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textidote: init at 0.8.3
Date: Sun, 23 Jun 2024 00:53:18 +0000
Message-ID: <321054.rc1649826209@nixpkgs.nixlore.dev>
In-Reply-To: <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
References: <321054@nixpkgs.nixlore.dev> <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321054#discussion_r1649826209
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textidote/package.nix b/pkgs/by-name/te/textidote/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  '';
> +
> +  # Recreates the wrapper from the `.deb`
> +  # The `.deb` seems to be manually created for every release; there's no script in the repo
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # copy generated jar file(s) to an appropriate location in $out

```suggestion
```

1. Redundant comment
2. comments in Bash are a bit useless, since they change the code without really change a thing.
