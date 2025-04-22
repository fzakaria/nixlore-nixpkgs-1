From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Tue, 22 Apr 2025 13:11:12 +0000
Message-ID: <400845.rc2054086485@nixpkgs.nixlore.dev>
In-Reply-To: <400845@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r2054086485
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-federation-tester/package.nix b/pkgs/by-name/ma/matrix-federation-tester/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  strictDeps = true;
> +
> +  meta = {
> +    mainProgram = "matrix-federation-tester";
> +    homepage = "https://github.com/matrix-org/matrix-federation-tester";
> +    description = "Tester for matrix federation written in golang";
> +    maintainers = with lib.maintainers; [ ma27 ];
> +  };

Cannot be merged as-is, this is missing a license: https://github.com/matrix-org/matrix-federation-tester/issues/150
