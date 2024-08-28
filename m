From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Wed, 28 Aug 2024 17:12:28 +0000
Message-ID: <337212.rc1735035129@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1733174292@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1733174292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1735035129
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/amazon-cloudwatch-agent.nix b/nixos/tests/amazon-cloudwatch-agent.nix
> @@ -0,0 +1,27 @@
> [...]
> +      };
> +
> +    testScript = ''
> +      start_all()
> +
> +      machine.wait_for_file("/etc/amazon-cloudwatch-agent/amazon-cloudwatch-agent.json")
> +      machine.wait_for_file("/etc/amazon-cloudwatch-agent/amazon-cloudwatch-agent.d/placeholder.json")
> +      machine.wait_for_file("/run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.pid")

Tests pass in ofBorg as well.
