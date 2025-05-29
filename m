From: "tsowell" <tsowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiremix: init at 0.4.0
Date: Thu, 29 May 2025 03:56:47 +0000
Message-ID: <411951.rc2113123872@nixpkgs.nixlore.dev>
In-Reply-To: <411951.patch.158bfaf73540@nixpkgs.nixlore.dev>
References: <411951@nixpkgs.nixlore.dev> <411951.patch.158bfaf73540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411951#discussion_r2113123872
X-GitHub-Login: tsowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiremix/package.nix b/pkgs/by-name/wi/wiremix/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mainProgram = "wiremix";
> +    homepage = "https://github.com/tsowell/wiremix";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with maintainers; [ tsowell ];
> +    platforms = platforms.linux;

Thanks for the feedback! I've made the suggested changes.
