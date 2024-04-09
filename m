From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pio: init at 0.25.6
Date: Tue, 09 Apr 2024 11:20:43 +0000
Message-ID: <296660.rc1557471165@nixpkgs.nixlore.dev>
In-Reply-To: <296660.patch.c81b99951d81@nixpkgs.nixlore.dev>
References: <296660@nixpkgs.nixlore.dev> <296660.patch.c81b99951d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296660#discussion_r1557471165
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-pio/package.nix b/pkgs/by-name/ca/cargo-pio/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  buildAndTestSubdir = "cargo-pio";
> +
> +  meta = with lib; {
> +    description = "Build Rust embedded projects with PlatformIO";
> +    homepage = "https://github.com/esp-rs/embuild/tree/master/cargo-pio";
> +    license = with lib.licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ dannixon ];

missing `mainProgram`
