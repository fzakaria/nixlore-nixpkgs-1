From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcegraph amp cli: init at 0.0.17
Date: Wed, 14 May 2025 11:06:21 +0000
Message-ID: <406949.rc2088682388@nixpkgs.nixlore.dev>
In-Reply-To: <406949.patch.2cd024877bf3@nixpkgs.nixlore.dev>
References: <406949@nixpkgs.nixlore.dev> <406949.patch.2cd024877bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406949#discussion_r2088682388
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ ripgrep ]}
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "Amp is an AI coding agent, in research preview from Sourcegraph. This is the CLI for Amp.";
> +    homepage = "https://github.com/sourcegraph/amp";

looks private/dead, in that case maybe there should be no homepage... but let's keep it, I see npmjs also lists that one.
