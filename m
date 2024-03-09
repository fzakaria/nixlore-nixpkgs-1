From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idb-companion: init at 1.1.8
Date: Sat, 09 Mar 2024 19:08:02 +0000
Message-ID: <290932.rc1518645976@nixpkgs.nixlore.dev>
In-Reply-To: <290932.rc1501180339@nixpkgs.nixlore.dev>
References: <290932@nixpkgs.nixlore.dev> <290932.rc1501180339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290932#discussion_r1518645976
X-GitHub-Login: sikmir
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

There is no such binary `idb-companion` in the bin. I see only `idb-companion.universal` in the bin. I'm not sure what is main program here, maybe `bin/idb-companion.universal/bin/idb_companion`. But in such case it should be symlinked into bin.
