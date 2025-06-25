From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 25 Jun 2025 11:18:04 +0000
Message-ID: <419487.rc2166466979@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2166466979
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Manages and restricts user screen time by enforcing time limits";
> +    homepage = "https://mjasnik.gitlab.io/timekpr-next/";
> +    license = lib.licenses.gpl3;

Strange that this license is documented on the [launchpad summary page](https://launchpad.net/timekpr-next), but isn't mentioned anywhere in the repo or the homepage!

EDIT: it is in-repo within the debian spec: https://git.launchpad.net/timekpr-next/tree/spec/timekpr-next.spec#n9
