From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dtfabric: init at 20230520
Date: Sun, 27 Apr 2025 03:51:03 +0000
Message-ID: <388306.rc2061991259@nixpkgs.nixlore.dev>
In-Reply-To: <388306.rc2061968864@nixpkgs.nixlore.dev>
References: <388306@nixpkgs.nixlore.dev> <388306.rc2061968864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388306#discussion_r2061991259
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtfabric/default.nix b/pkgs/development/python-modules/dtfabric/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pip
> +    pyyaml
> +  ];
> +
> +  disabled = pythonOlder "3.8";
> +
> +  pythonImportsCheck = [ "dtfabric" ];
> +

Okay, should be resolved via https://github.com/NixOS/nixpkgs/pull/388306/files#diff-c87c800d4741295d63fae6141e8f247fb757e48dd509635d567ef05bd1537dcfR40 - please let me know if this should be done in a better way :+1:
