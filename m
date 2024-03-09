From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idb-companion: init at 1.1.8
Date: Sat, 09 Mar 2024 15:19:48 +0000
Message-ID: <290932.rc1518588386@nixpkgs.nixlore.dev>
In-Reply-To: <290932.rc1501180339@nixpkgs.nixlore.dev>
References: <290932@nixpkgs.nixlore.dev> <290932.rc1501180339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290932#discussion_r1518588386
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

hmm @sikmir : can you please elaborate more on what this means?
