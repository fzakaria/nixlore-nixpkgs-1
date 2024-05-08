From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga-cli: init at 0.4.0
Date: Wed, 08 May 2024 20:01:48 +0000
Message-ID: <310184.rc1594562540@nixpkgs.nixlore.dev>
In-Reply-To: <310184.rc1594537926@nixpkgs.nixlore.dev>
References: <310184@nixpkgs.nixlore.dev> <310184.rc1594537926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310184#discussion_r1594562540
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga-cli/package.nix b/pkgs/by-name/op/openfga-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    installShellCompletion $completions_dir/*
> +  '';
> +
> +  meta = with lib; {
> +    description = "A cross-platform CLI to interact with an OpenFGA server";
> +    license = licenses.asl20;
> +    homepage = "https://github.com/openfga/cli";
> +    maintainers = with maintainers; [ jlesquembre ];

Done
