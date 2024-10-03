From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlink: init at 0.0.9
Date: Thu, 03 Oct 2024 17:16:02 +0000
Message-ID: <346178.rc1786581907@nixpkgs.nixlore.dev>
In-Reply-To: <346178.rc1786394904@nixpkgs.nixlore.dev>
References: <346178@nixpkgs.nixlore.dev> <346178.rc1786394904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346178#discussion_r1786581907
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlink/package.nix b/pkgs/by-name/wl/wlink/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = with lib; {
> +    description = "WCH-Link flash tool for WCH's RISC-V MCUs(CH32V, CH56X, CH57X, CH58X, CH59X, CH32L103, CH32X035, CH641, CH643)";
> +    homepage = "https://crates.io/crates/wlink";
> +    license = with licenses; [
> +      mit # or
> +      asl20
> +    ];
> +    platforms = platforms.linux;

Ah forgot to mention, remember to add `stdenv` to the arguments up top
