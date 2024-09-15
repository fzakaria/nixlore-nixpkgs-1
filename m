From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Sun, 15 Sep 2024 11:11:02 +0000
Message-ID: <339533.rc1760023271@nixpkgs.nixlore.dev>
In-Reply-To: <339533@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1760023271
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cato/package.nix b/pkgs/by-name/ca/cato/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Cato";
> +    homepage = "https://www.catonetworks.com/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ yarekt ];
> +    platforms = [ platforms.linux ];

Since this is a prebuilt package (https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1746808083), I assume it was built for `x86_64-linux`? In this case, `platforms` should not be set to _all_ Linux platforms.
