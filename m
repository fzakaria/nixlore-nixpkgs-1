From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Sat, 22 Mar 2025 16:29:29 +0000
Message-ID: <388939.rc2008808769@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2007466047@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2007466047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2008808769
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,530 @@
> [...]
> +      ''
> +    ]
> +  );
> +
> +  postalCli = pkgs.symlinkJoin {
> +    name = "postal";
> +    paths = [ wrapper ];
> +  };

My mistake :) I rewrote the wrapper and move it to `environment.systemPackages`
