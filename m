From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gita: 0.11.9 -> 0.16.6.1
Date: Sat, 04 Nov 2023 14:42:38 +0000
Message-ID: <264155.rc1382408798@nixpkgs.nixlore.dev>
In-Reply-To: <264155.patch.b3932a831207@nixpkgs.nixlore.dev>
References: <264155@nixpkgs.nixlore.dev> <264155.patch.b3932a831207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264155#discussion_r1382408798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gita/default.nix b/pkgs/applications/version-management/gita/default.nix
> @@ -26,22 +26,8 @@ buildPythonApplication rec {
> [...]
> -    pytest
> -  ];
> -
> -  checkPhase = ''
> -    git init
> -    pytest tests
> -  '';
> +  # 3 of the tests are failing

Some more details would have been great. Without those no one ca n assess if those are common failure or not.
