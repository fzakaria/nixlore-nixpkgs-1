From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idb-companion: init at 1.1.8
Date: Wed, 13 Mar 2024 06:27:56 +0000
Message-ID: <290932.rc1522598445@nixpkgs.nixlore.dev>
In-Reply-To: <290932.rc1521941954@nixpkgs.nixlore.dev>
References: <290932@nixpkgs.nixlore.dev> <290932.rc1521941954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290932#discussion_r1522598445
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idb-companion/package.nix b/pkgs/by-name/id/idb-companion/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    tar -xzf $src
> +
> +    runHook postUnpack
> +  '';

Thanks, I also had to modify the installPhase a bit to match the new path.
fixed in latest commit.
