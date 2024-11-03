From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Sun, 03 Nov 2024 18:40:56 +0000
Message-ID: <347640.rc1827041933@nixpkgs.nixlore.dev>
In-Reply-To: <347640.rc1826975325@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev> <347640.rc1826975325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1827041933
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-dummy/default.nix b/pkgs/development/python-modules/git-dummy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion --cmd git-dummy \
> +      --bash <($out/bin/git-dummy --show-completion bash) \
> +      --fish <($out/bin/git-dummy --show-completion fish) \
> +      --zsh <($out/bin/git-dummy --show-completion zsh)
> +  '';
> +

The tests are currently broken, but I have added the parts to be able to run the tests.
