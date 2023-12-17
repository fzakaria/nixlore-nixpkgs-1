From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipam: init at 0.3.0-1
Date: Sun, 17 Dec 2023 10:27:07 +0000
Message-ID: <274943.rc1429116660@nixpkgs.nixlore.dev>
In-Reply-To: <274943.patch.8d7184f6ae4f@nixpkgs.nixlore.dev>
References: <274943@nixpkgs.nixlore.dev> <274943.patch.8d7184f6ae4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274943#discussion_r1429116660
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipam/package.nix b/pkgs/by-name/ip/ipam/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --bash <($out/bin/ipam completion bash) \
> +      --fish <($out/bin/ipam completion fish) \
> +      --zsh <($out/bin/ipam completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A cli based IPAM written in Go with PowerDNS support";
> +    homepage = "https://ipam.lauka.net/";

```suggestion
    homepage = "https://ipam.lauka.net/";
    changelog = "https://codeberg.org/lauralani/ipam/releases/tag/v${version}";
```
nit
