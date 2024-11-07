From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamctl: init at 0.9.5
Date: Thu, 07 Nov 2024 13:36:07 +0000
Message-ID: <347186.rc1832693594@nixpkgs.nixlore.dev>
In-Reply-To: <347186.patch.db252479c44f@nixpkgs.nixlore.dev>
References: <347186@nixpkgs.nixlore.dev> <347186.patch.db252479c44f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347186#discussion_r1832693594
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gevent-eventemitter/default.nix b/pkgs/development/python-modules/gevent-eventemitter/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ gevent ];
> +
> +  pythonImportsCheck = [ "eventemitter" ];
> +

Could you enable tests with `pytestCheckHook`?
