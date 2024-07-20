From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: init at 0.1.1
Date: Sat, 20 Jul 2024 07:33:42 +0000
Message-ID: <326261.rc1685299026@nixpkgs.nixlore.dev>
In-Reply-To: <326261.r2189795091@nixpkgs.nixlore.dev>
References: <326261@nixpkgs.nixlore.dev> <326261.r2189795091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326261#discussion_r1685299026
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/optinix/default.nix b/pkgs/tools/misc/optinix/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    installShellCompletion --cmd optinix \
> +      --bash <($out/bin/optinix completion bash) \
> +      --fish <($out/bin/optinix completion fish) \
> +      --zsh <($out/bin/optinix completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tool for searching options in Nix.";

Thanks for accepting the review suggestion, @hmajid2301, much appreciated, on more it: 🙂 
> meta.description must […] [n]ot end with a period (or any punctuation for that matter).

— https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
```suggestion
    description = "Tool for searching options in Nix";
```
