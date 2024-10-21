From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aicommit2: init at 2.1.5
Date: Mon, 21 Oct 2024 09:42:42 +0000
Message-ID: <329349.rc1808438581@nixpkgs.nixlore.dev>
In-Reply-To: <329349.rc1808191297@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev> <329349.rc1808191297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1808438581
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    patchShebangs $out/lib/aicommit2/dist/cli.mjs
> +    ln -s $out/lib/aicommit2/dist/cli.mjs $out/bin/aicommit2
> +    ln -s $out/lib/aicommit2/dist/cli.mjs $out/bin/aic2
> +  '';

done
