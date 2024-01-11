From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Thu, 11 Jan 2024 18:37:20 +0000
Message-ID: <275195.rc1449256022@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1430395382@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1430395382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1449256022
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    flaky
> +    gymnasium
> +    pytestCheckHook
> +    pyyaml
> +    scipy
> +  ]
> +  ++ passthru.optional-dependencies.checkpointing
> +  ;

oop, didn't realize that was a formatter doing that! yeah i'm in favor of picking a formatter and skipping the bike-shedding altogether. (in fact, i really wish nixpkgs just had a formatter specified)
