From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-envtest: init at 0.18.2
Date: Sun, 05 May 2024 11:31:53 +0000
Message-ID: <307690.rc1590284597@nixpkgs.nixlore.dev>
In-Reply-To: <307690.rc1590281862@nixpkgs.nixlore.dev>
References: <307690@nixpkgs.nixlore.dev> <307690.rc1590281862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307690#discussion_r1590284597
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/setup-envtest/package.nix b/pkgs/by-name/se/setup-envtest/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  } + "/tools/setup-envtest";
> +
> +  vendorHash = "sha256-Xr5b/CRz/DMmoc4bvrEyAZcNufLIZOY5OGQ6yw4/W9k=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "Tool that manages binaries for envtest. It can be used to download new binaries, list currently installed and available ones, and clean up versions.";

@momeemt, thank you very much for your suggestion, which I have applied! :)
