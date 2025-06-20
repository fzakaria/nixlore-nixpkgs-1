From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Fri, 20 Jun 2025 15:18:24 +0000
Message-ID: <417959.rc2159219745@nixpkgs.nixlore.dev>
In-Reply-To: <417959.rc2158812468@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev> <417959.rc2158812468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2159219745
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    in
> +    ''
> +      installShellCompletion --cmd foxglove \
> +        --bash <(${emulator} $out/bin/foxglove completion bash) \
> +        --fish <(${emulator} $out/bin/foxglove completion fish) \
> +        --zsh <(${emulator} $out/bin/foxglove completion zsh)
> +    ''
> +  );

Ah, I wasn't aware it was part of a merged commit. It's now been reverted with. https://github.com/NixOS/nixpkgs/commit/2cf25e711ce4721cdac41ac20d8d153bc3af6acc
