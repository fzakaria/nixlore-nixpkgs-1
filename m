From: "claha" <claha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glances: init
Date: Fri, 01 Nov 2024 07:43:12 +0000
Message-ID: <303320.rc1825543784@nixpkgs.nixlore.dev>
In-Reply-To: <303320.rc1825342607@nixpkgs.nixlore.dev>
References: <303320@nixpkgs.nixlore.dev> <303320.rc1825342607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303320#discussion_r1825543784
X-GitHub-Login: claha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/glances.nix b/nixos/tests/glances.nix
> @@ -0,0 +1,36 @@
> [...]
> +      };
> +  };
> +
> +  testScript = ''
> +    machine_default.start()
> +    machine_default.wait_for_unit("glances.service")
> +    machine_default.wait_for_open_port(61208)
> +

Do you now of any modules that does a test like this to use for inspiration? (this is my first contribution)
