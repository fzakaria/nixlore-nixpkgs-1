From: "MH0386" <MH0386@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fvm: init at 3.2.1
Date: Mon, 23 Dec 2024 21:27:56 +0000
Message-ID: <367700.rc1896134263@nixpkgs.nixlore.dev>
In-Reply-To: <367700.rc1896079820@nixpkgs.nixlore.dev>
References: <367700@nixpkgs.nixlore.dev> <367700.rc1896079820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367700#discussion_r1896134263
X-GitHub-Login: MH0386
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      --zsh <($out/bin/fvm --generate-shell-completion zsh)
> +  '';
> +  meta = with lib; {
> +    description = "Flutter Version Management: A simple CLI to manage Flutter SDK versions.";
> +    homepage = "https://fvm.app";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    # maintainers = with maintainers; [  ];

in the same branch?
