From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Tue, 30 Jul 2024 13:23:58 +0000
Message-ID: <330897.rc1696959488@nixpkgs.nixlore.dev>
In-Reply-To: <330897.rc1696460503@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.rc1696460503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1696959488
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -16,34 +17,34 @@
> [...]
> +  # checkPhase = ''
> +  #   runHook preCheck
> +  #   build/unit-tests-core
> +  #   build/unit-tests-daemon # some tests fail
> +  #   build/unit-tests-rib
> +  #   build/unit-tests-tools
> +  #   runHook postCheck
> +  # '';

Removed
