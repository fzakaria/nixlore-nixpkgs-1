From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: init at 0.5
Date: Mon, 25 Mar 2024 11:39:09 +0000
Message-ID: <298449.rc1537451847@nixpkgs.nixlore.dev>
In-Reply-To: <298449.patch.feb95b45f0f8@nixpkgs.nixlore.dev>
References: <298449@nixpkgs.nixlore.dev> <298449.patch.feb95b45f0f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298449#discussion_r1537451847
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myanon/package.nix b/pkgs/by-name/my/myanon/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ppomes";
> +    repo = "myanon";
> +    rev = "refs/tags/v0.5";
> +    hash = "sha256-A4Qg8RvpkKgXoGTidshUyfX6FnhPR2ih1Nyne8Y87HA=";
> +  };
> +  pname = "myanon";
> +  version = "0.5";

Usually `pname` and `version` are the first attribute of the derivation.
