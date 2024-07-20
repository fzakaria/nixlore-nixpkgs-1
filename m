From: "hmajid2301" <hmajid2301@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: init at 0.1.1
Date: Sat, 20 Jul 2024 11:53:35 +0000
Message-ID: <326261.rc1685403156@nixpkgs.nixlore.dev>
In-Reply-To: <326261.rc1685298165@nixpkgs.nixlore.dev>
References: <326261@nixpkgs.nixlore.dev> <326261.rc1685298165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326261#discussion_r1685403156
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/optinix/default.nix b/pkgs/tools/misc/optinix/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    installShellCompletion --cmd optinix \
> +      --bash <($out/bin/optinix completion bash) \
> +      --fish <($out/bin/optinix completion fish) \
> +      --zsh <($out/bin/optinix completion zsh)
> +  '';
> +
> +  meta = with lib; {

interesting now my LSP starts to throw some warnings :thinking:
