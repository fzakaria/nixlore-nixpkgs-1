From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.orbax-checkpoint: 0.5.5 -> 0.5.7
Date: Tue, 02 Apr 2024 22:31:35 +0000
Message-ID: <300913.rc1548698463@nixpkgs.nixlore.dev>
In-Reply-To: <300913.patch.766f3e85e1f4@nixpkgs.nixlore.dev>
References: <300913@nixpkgs.nixlore.dev> <300913.patch.766f3e85e1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300913#discussion_r1548698463
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -1,43 +1,43 @@
> [...]
> -, pytest-xdist
> -, pytestCheckHook
> -, pythonOlder
>  , pyyaml
>  , tensorstore
>  , typing-extensions
> +, pytest-xdist
> +, pytestCheckHook

were any arguments added or removed here? if not, let's avoid polluting the git blame
