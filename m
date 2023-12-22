From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ovn/ovn-lts: init at 23.09.1/22.03.5, openvswitch*: improve checks
Date: Fri, 22 Dec 2023 17:49:01 +0000
Message-ID: <275850.rc1435250725@nixpkgs.nixlore.dev>
In-Reply-To: <275850.rc1435171660@nixpkgs.nixlore.dev>
References: <275850@nixpkgs.nixlore.dev> <275850.rc1435171660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275850#discussion_r1435250725
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovn/generic.nix b/pkgs/by-name/ov/ovn/generic.nix
> @@ -0,0 +1,90 @@
> [...]
> +    unbound
> +    xdp-tools
> +  ];
> +
> +  buildInputs = [
> +    pkg-config
> +    python3
> +  ];

Yeah, this isn't the first time. I find these names quite obtuse. Thanks for re-clarifying.
