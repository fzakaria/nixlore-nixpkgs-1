From: "AnyTimeTraveler" <AnyTimeTraveler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Sun, 21 Apr 2024 12:20:44 +0000
Message-ID: <304603.rc1573733801@nixpkgs.nixlore.dev>
In-Reply-To: <304603.rc1573584298@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev> <304603.rc1573584298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#discussion_r1573733801
X-GitHub-Login: AnyTimeTraveler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aphorme/package.nix b/pkgs/by-name/ap/aphorme/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A program launcher for window managers, written in Rust";
> +    mainProgram = "aphorme";
> +    homepage = "https://github.com/Iaphetes/aphorme_launcher";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ anytimetraveler ];
> +    platforms = platforms.linux;

As I started with a copy of the build-script for another package, I did not know about this.
Will change in amended commit to keep commit-count down.
