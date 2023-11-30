From: "mjgallag" <mjgallag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crossplane-cli: init at 1.14.3
Date: Thu, 30 Nov 2023 00:29:51 +0000
Message-ID: <265354.rc1410020225@nixpkgs.nixlore.dev>
In-Reply-To: <265354.patch.97d9f6ddeb5c@nixpkgs.nixlore.dev>
References: <265354@nixpkgs.nixlore.dev> <265354.patch.97d9f6ddeb5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265354#discussion_r1410020225
X-GitHub-Login: mjgallag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossplane-cli/package.nix b/pkgs/by-name/cr/crossplane-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://www.crossplane.io/";
> +    changelog = "https://github.com/crossplane/crossplane/releases/tag/v${version}";
> +    description = "Utility to make using Crossplane easier";
> +    mainProgram = "crossplane-cli";

@selfuryon if my suggestion above is accepted this would also change to `crossplane`.
