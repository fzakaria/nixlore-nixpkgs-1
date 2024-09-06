From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Fri, 06 Sep 2024 08:09:30 +0000
Message-ID: <321599.rc1746686036@nixpkgs.nixlore.dev>
In-Reply-To: <321599.rc1746636441@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.rc1746636441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1746686036
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      cp $out/bin/bleep temp/bleep
> +      PATH="./temp:$PATH"
> +
> +      installShellCompletion --cmd bleep \
> +        --bash <(bleep install-tab-completions-bash --stdout) \
> +        --zsh <(bleep install-tab-completions-zsh --stdout) \
> +    '';
> +

I am opposed to this one, or is it able to cover the fact that we have to maintain 3 hashes for this package?
