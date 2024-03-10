From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idb-companion: init at 1.1.8
Date: Sun, 10 Mar 2024 04:05:46 +0000
Message-ID: <290932.rc1518718350@nixpkgs.nixlore.dev>
In-Reply-To: <290932.rc1501180339@nixpkgs.nixlore.dev>
References: <290932@nixpkgs.nixlore.dev> <290932.rc1501180339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290932#discussion_r1518718350
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idb-companion/package.nix b/pkgs/by-name/id/idb-companion/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A powerful command line tool for automating iOS simulators and devices";
> +    homepage = "https://github.com/facebook/idb";
> +    license = licenses.mit;
> +    platforms = platforms.darwin;
> +    mainProgram = "idb-companion";

Thanks for pointing that out. 
Indeed the `idb_companion` I needed was inside the path you mentioned.
I added a symlink step to install phase.
