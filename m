From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: init at 1.4.1
Date: Thu, 17 Apr 2025 05:21:41 +0000
Message-ID: <399064.rc2048250839@nixpkgs.nixlore.dev>
In-Reply-To: <399064.rc2048022193@nixpkgs.nixlore.dev>
References: <399064@nixpkgs.nixlore.dev> <399064.rc2048022193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399064#discussion_r2048250839
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    installShellFiles
> +  ];
> +  postInstall = ''
> +    installShellCompletion --cmd usque \
> +      --bash <($out/bin/usque completion bash) \
> +      --fish <($out/bin/usque completion fish) \
> +      --zsh <($out/bin/usque completion zsh)
> +  '';

Guess we can do a treewide change for all the packages that do not have this guard.
