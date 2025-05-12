From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-sasl: init at 0.13.2
Date: Mon, 12 May 2025 07:15:01 +0000
Message-ID: <406282.rc2083986247@nixpkgs.nixlore.dev>
In-Reply-To: <406282.patch.d5d36eb2271f@nixpkgs.nixlore.dev>
References: <406282@nixpkgs.nixlore.dev> <406282.patch.d5d36eb2271f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406282#discussion_r2083986247
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-sasl/package.nix b/pkgs/by-name/qu/quick-sasl/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    quickder
> +    libev
> +    e2fsprogs
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Maybe add a `mainProgram`? For me, it makes sense for it to be the server executable.
