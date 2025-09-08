From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Mon, 08 Sep 2025 20:34:21 +0000
Message-ID: <418826.rc2331316611@nixpkgs.nixlore.dev>
In-Reply-To: <418826.rc2330353080@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev> <418826.rc2330353080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#discussion_r2331316611
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp-over-tcp/package.nix b/pkgs/by-name/ud/udp-over-tcp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    homepage = "https://github.com/mullvad/udp-over-tcp";
> +    description = "Proxy UDP traffic over a TCP stream";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ timschumi ];
> +    # No single mainProgram is listed here because tcp2udp and udp2tcp are equally important.

Thanks, much appreciated! :^)
