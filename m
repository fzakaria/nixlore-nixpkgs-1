From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Wed, 28 Feb 2024 22:41:53 +0000
Message-ID: <279891.rc1506763663@nixpkgs.nixlore.dev>
In-Reply-To: <279891.patch.4cb5b43a566e@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.patch.4cb5b43a566e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1506763663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --bash <($out/bin/rosa completion bash) \
> +      --fish <($out/bin/rosa completion fish) \
> +      --zsh <($out/bin/rosa completion zsh)
> +  '';
> +
> +  preCheck = ''
> +    ln -s $GOPATH/bin/rosa rosa
> +  '';

How does that interact with go test?
