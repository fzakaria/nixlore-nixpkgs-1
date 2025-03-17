From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarlint-ls: update 3.14.1 -> 3.17.0 and fix test
Date: Mon, 17 Mar 2025 10:18:21 +0000
Message-ID: <390097.rc1998406427@nixpkgs.nixlore.dev>
In-Reply-To: <390097.patch.ac8dacb4f63a@nixpkgs.nixlore.dev>
References: <390097@nixpkgs.nixlore.dev> <390097.patch.ac8dacb4f63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390097#discussion_r1998406427
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
> @@ -6,34 +6,28 @@
> [...]
> +    hash = "sha256-9ZZPAkfYnHYaPFGo/WfOhUIZ+Aq7SNsVmyXgDwe68gk=";
>    };
>  
> -  # Replaces unavailable versions with available ones in maven central. Can be
> -  # removed again if
> -  # https://github.com/SonarSource/sonarlint-language-server/pull/427 is
> -  # merged.
> -  patches = [ ./sonar-analyzers-versions.patch ];

Please also remove the patch file :)
