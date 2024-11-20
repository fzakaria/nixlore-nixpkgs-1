From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Wed, 20 Nov 2024 09:26:02 +0000
Message-ID: <356023.rc1849935810@nixpkgs.nixlore.dev>
In-Reply-To: <356023.rc1849840351@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.rc1849840351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1849935810
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/supportedSystems.nix b/ci/supportedSystems.nix
> @@ -0,0 +1,7 @@
> +[
> +  "aarch64-linux"
> +  "aarch64-darwin"
> +  #"i686-linux"  # !!!

I'd say let's keep this PR focused on just mirroring what ofborg/Hydra do, especially because we need to see how GitHub Actions handles it for Nixpkgs volume.
