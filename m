From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 25 Apr 2024 20:02:32 +0000
Message-ID: <304943.rc1580059167@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.05aa7993a01d@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.05aa7993a01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580059167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamfiles/default.nix b/pkgs/development/python-modules/steamfiles/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [
> +    protobuf
> +    protobuf3-to-dict
> +  ];
> +

Can we execute the tests https://github.com/twstagg/steamfiles/tree/master/tests ?
