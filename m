From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Thu, 11 Jan 2024 17:30:34 +0000
Message-ID: <275195.rc1449182609@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1430395382@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1430395382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1449182609
X-GitHub-Login: SomeoneSerge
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

honestly, I think we shouldn't be arguing over formatting but over formatters? Btw the rfc's nixfmt might actually put `;` on the separate line jaja
