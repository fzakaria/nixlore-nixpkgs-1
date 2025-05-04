From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sun, 04 May 2025 10:58:24 +0000
Message-ID: <403862.rc2072585626@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072365342@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072365342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072585626
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/tests/ping-pong-shared/default.nix b/pkgs/by-name/so/sobjectizer/tests/ping-pong-shared/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    cmake
> +    sobjectizer
> +  ];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    ./${name} -r 1000
> +  '';

Yes! My fingers went automatic on that one :sweat_smile:
