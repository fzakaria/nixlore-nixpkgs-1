From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cebra: init at 0.5.0
Date: Tue, 22 Apr 2025 20:40:56 +0000
Message-ID: <400673.rc2054841716@nixpkgs.nixlore.dev>
In-Reply-To: <400673.rc2054815811@nixpkgs.nixlore.dev>
References: <400673@nixpkgs.nixlore.dev> <400673.rc2054815811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400673#discussion_r2054841716
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cebra/default.nix b/pkgs/development/python-modules/cebra/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    hash = "sha256-wNTuK5i9VJvRQg10G1xtzf4bMIaRqdOQzTD4P08viZw=";
> +  };
> +
> +  disabled = pythonOlder "3.9";
> +
> +  # not checking for deps since it fails to test without literate_dataclasses
> +  doCheck = false;
> +  dontCheckRuntimeDeps = true;

Like, if it's a core dependency, and it's missing from nixpkgs, doesn't that mean this package does not work at all?
