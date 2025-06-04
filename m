From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tscli: init at 0.0.7
Date: Wed, 04 Jun 2025 23:46:48 +0000
Message-ID: <413709.rc2127608669@nixpkgs.nixlore.dev>
In-Reply-To: <413709.rc2125239601@nixpkgs.nixlore.dev>
References: <413709@nixpkgs.nixlore.dev> <413709.rc2125239601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413709#discussion_r2127608669
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tscli/package.nix b/pkgs/by-name/ts/tscli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    installShellCompletion --cmd tscli \
> +      --bash <($out/bin/tscli -k XXX completion bash) \
> +      --fish <($out/bin/tscli -k XXX completion fish) \
> +      --zsh <($out/bin/tscli -k XXX completion zsh)
> +  '';
> +
> +  meta = {
> +    description = "A CLI tool to interact with the Tailscale API";

Opened https://github.com/NixOS/nixpkgs/pull/414083 to fix this and 400-odd other occurrences. Please take a look.
