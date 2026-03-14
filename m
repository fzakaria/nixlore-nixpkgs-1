From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openleadr-rs: init at 0.1.3
Date: Sat, 14 Mar 2026 01:19:17 +0000
Message-ID: <351771.rc2934421251@nixpkgs.nixlore.dev>
In-Reply-To: <351771.rc2934347070@nixpkgs.nixlore.dev>
References: <351771@nixpkgs.nixlore.dev> <351771.rc2934347070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351771#discussion_r2934421251
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openleadr-rs/package.nix b/pkgs/by-name/op/openleadr-rs/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      OpenADR is a protocol for automated demand-response in electricity
> +      grids, like dynamic pricing or load shedding. The OpenADR alliance is
> +      responsible for the standard, which can be downloaded free of charge.
> +      This is an OpenADR 3.0 client (VEN) library and a server (VTN)
> +      implementation, both written in Rust.
> +    '';
> +    homepage = "https://github.com/OpenLEADR/openleadr-rs";
> +    license = with lib.licenses; [ mit ]; # Also licensed under Apache 2.0.

In retrospect it's obvious that you can just put multiple licenses in the _array_ if something is dual-licensed, but for some reason I was looking around for an `mit-asl20`.

Thank you!
