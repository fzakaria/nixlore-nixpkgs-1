From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hcp: init at 0.8.0
Date: Sat, 18 Jan 2025 14:09:05 +0000
Message-ID: <370162.rc1921072938@nixpkgs.nixlore.dev>
In-Reply-To: <370162.patch.845e0e72b22e@nixpkgs.nixlore.dev>
References: <370162@nixpkgs.nixlore.dev> <370162.patch.845e0e72b22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370162#discussion_r1921072938
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "HCP Command-Line Interface";
> +    homepage = "https://github.com/hashicorp/hcp";
> +    changelog = "https://github.com/hashicorp/hcp/raw/v${version}/CHANGELOG.md";

There is also `https://github.com/hashicorp/hcp/releases/tag/v${version}` which is more common in nixpkgs.

One shows all changes, the other only changes in that version. Either is fine I think.
