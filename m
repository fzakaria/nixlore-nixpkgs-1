From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sun, 08 Sep 2024 08:47:45 +0000
Message-ID: <337953.rc1749143019@nixpkgs.nixlore.dev>
In-Reply-To: <337953.rc1739911235@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.rc1739911235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1749143019
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  dependencies = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  build-system = [ poetry-core ];
> +

Done 👍
