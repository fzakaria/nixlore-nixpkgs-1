From: "K4rlosReyes" <K4rlosReyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312package.metaflow: init at 2.13.9
Date: Tue, 11 Feb 2025 06:35:38 +0000
Message-ID: <380873.rc1950302987@nixpkgs.nixlore.dev>
In-Reply-To: <380873.rc1950292604@nixpkgs.nixlore.dev>
References: <380873@nixpkgs.nixlore.dev> <380873.rc1950292604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380873#discussion_r1950302987
X-GitHub-Login: K4rlosReyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  # missing metaflow_test
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Open Source AI/ML Platform";
> +    homepage = "https://metaflow.org/";
> +    changelog = "https://github.com/Netflix/metaflow/compare/2.13.8...2.13.9";

That's what they have in their release, no CHANGELOG.md available
