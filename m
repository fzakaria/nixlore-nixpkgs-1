From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okms-cli: init at 0.1.2
Date: Mon, 25 Nov 2024 08:17:55 +0000
Message-ID: <355475.rc1856064970@nixpkgs.nixlore.dev>
In-Reply-To: <355475.patch.d6aa244edf62@nixpkgs.nixlore.dev>
References: <355475@nixpkgs.nixlore.dev> <355475.patch.d6aa244edf62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355475#discussion_r1856064970
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/okms-cli/package.nix b/pkgs/by-name/ok/okms-cli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  vendorHash = "sha256-DyIqsvqTi6Yq8MADty/iSiDLgdd2vP/IDyCOm0yaQzk=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.commit=${src.rev}"

Note: this will not be the commit hash. It is just the same rev value as set above.
