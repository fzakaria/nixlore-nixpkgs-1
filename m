From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Tue, 19 Dec 2023 15:44:17 +0000
Message-ID: <275195.rc1431595687@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1430395382@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1430395382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1431595687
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

I was thinking
```
]
++ passthru...;
```
or 
```
] ++ passthru...;
```
but honestly it's not a big deal, i don't feel it should be a blocker for this pr
