From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delsum: init at 1.0.0
Date: Fri, 20 Jun 2025 16:30:06 +0000
Message-ID: <418463.rc2159344953@nixpkgs.nixlore.dev>
In-Reply-To: <418463.rc2159333336@nixpkgs.nixlore.dev>
References: <418463@nixpkgs.nixlore.dev> <418463.rc2159333336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418463#discussion_r2159344953
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delsum/package.nix b/pkgs/by-name/de/delsum/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/8051Enthusiast/delsum";
> +    description = "A reverse engineer's checksum toolbox";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ timschumi ];
> +    mainProgram = "delsum";
> +  };
> +}

Ah, interesting, `buildRustPackage` supports `finalAttrs`. I'll have to remember to look into porting that over to the Ghidra extensions system at some point.

Will fix, together with the rest.
