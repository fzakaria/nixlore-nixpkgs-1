From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 20:31:23 +0000
Message-ID: <374647.rc1958750131@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958750131
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-server/package.nix b/pkgs/by-name/fi/firezone-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  passthru.tests = {
> +    inherit (nixosTests) firezone;
> +  };
> +
> +  meta = {
> +    description = "Backend server for the Firezone zero-trust access platform";
> +    homepage = "https://github.com/firezone/firezone";
> +    license = lib.licenses.asl20;

The Elixir code is **not** Apache licensed: https://github.com/firezone/firezone?tab=readme-ov-file#license
