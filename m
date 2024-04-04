From: "nokazn" <nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proto: init at 0.32.2
Date: Thu, 04 Apr 2024 18:04:16 +0000
Message-ID: <301492.rc1552193657@nixpkgs.nixlore.dev>
In-Reply-To: <301492.rc1551906958@nixpkgs.nixlore.dev>
References: <301492@nixpkgs.nixlore.dev> <301492.rc1551906958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301492#discussion_r1552193657
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      If you use language runtimes installed by proto, you need to set `''${PROTO_HOME:-$HOME/.proto}/bin` to `PATH` in your shell startup files.
> +    '';
> +    homepage = "https://moonrepo.dev/proto";
> +    changelog = "https://github.com/moonrepo/proto/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ nokazn ];
> +    mainProgram = "proto";
> +  };

Added in https://github.com/NixOS/nixpkgs/pull/301492/commits/b42ac809231651028ac50ffb38d41857348b9ee1. Thank you.
