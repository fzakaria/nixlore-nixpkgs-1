From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 25 Apr 2024 20:02:18 +0000
Message-ID: <304943.rc1580058952@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.05aa7993a01d@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.05aa7993a01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580058952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamfiles/default.nix b/pkgs/development/python-modules/steamfiles/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "steamfiles";
> +    rev = "18bb08d5ff8b0e36d4cc14453deaf58d721339e4";
> +    hash = "sha256-CRzX4mKvBVYC0ayu2bq6aAzhAWPW0m737cw1gfBRj7U=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

same here
