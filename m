From: "clementpoiret" <clementpoiret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bibiman: init at 0.11.0
Date: Mon, 10 Mar 2025 10:36:15 +0000
Message-ID: <387542.rc1987024718@nixpkgs.nixlore.dev>
In-Reply-To: <387542.rc1985113801@nixpkgs.nixlore.dev>
References: <387542@nixpkgs.nixlore.dev> <387542.rc1985113801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387542#discussion_r1987024718
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A TUI for fast and simple interacting with your BibLaTeX database";
> +    homepage = "https://codeberg.org/lukeflo/bibiman";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ clementpoiret ];
> +    mainProgram = "bibiman";
> +    platforms = platforms.x86_64;

Done, I switched to `platforms.linux`
