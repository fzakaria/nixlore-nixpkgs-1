From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hanko: init at 0.5.2
Date: Tue, 17 Dec 2024 22:04:31 +0000
Message-ID: <366005.rc1889288145@nixpkgs.nixlore.dev>
In-Reply-To: <366005.rc1889272811@nixpkgs.nixlore.dev>
References: <366005@nixpkgs.nixlore.dev> <366005.rc1889272811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366005#discussion_r1889288145
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    installManPage assets/manpages/*.1
> +
> +    installShellCompletion assets/completions/hanko.bash
> +    installShellCompletion assets/completions/_hanko
> +    installShellCompletion assets/completions/hanko.fish
> +  '';
> +
> +  meta = with lib; {

More detailed discussion can be found at https://github.com/NixOS/nixpkgs/issues/208242 — it's a style lint done for new packages but it hasn't been implemented for older packages yet
