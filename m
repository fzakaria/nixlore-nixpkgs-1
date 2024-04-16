From: "TheRealKeto" <TheRealKeto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castero: init at 0.9.5
Date: Tue, 16 Apr 2024 22:05:25 +0000
Message-ID: <303771.rc1567988450@nixpkgs.nixlore.dev>
In-Reply-To: <303771.rc1565215560@nixpkgs.nixlore.dev>
References: <303771@nixpkgs.nixlore.dev> <303771.rc1565215560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303771#discussion_r1567988450
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castero/package.nix b/pkgs/by-name/ca/castero/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = "castero";
> +    description = "TUI podcast client for the terminal";
> +    homepage = "https://github.com/xgi/castero";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ keto ];

~~I'm also trying to run tests (since the repository has them), how do I go about doing that? `pytestFlagsArray` doesn't seem to do the trick~~ I figured it out, nevermind
