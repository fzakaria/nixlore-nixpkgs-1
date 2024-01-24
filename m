From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Wed, 24 Jan 2024 22:54:46 +0000
Message-ID: <275195.rc1465640779@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1449167364@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1449167364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1465640779
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cloudpickle
> +    numpy
> +    torch
> +  ];
> +
> +  pythonImportsCheck = [
> +    "tensordict"
> +    "tensordict._tensordict"

Looks like it's still there?
