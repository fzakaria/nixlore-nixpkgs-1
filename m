From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udp-over-tcp: init at 0.4.0 (+ nixos/udp-over-tcp)
Date: Mon, 08 Sep 2025 14:02:35 +0000
Message-ID: <418826.rc2330353080@nixpkgs.nixlore.dev>
In-Reply-To: <418826.patch.9df284940994@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev> <418826.patch.9df284940994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826#discussion_r2330353080
X-GitHub-Login: SuperSandro2000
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

nice comment👍🏼
