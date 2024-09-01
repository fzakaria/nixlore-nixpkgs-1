From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netfetch: init at 5.2.10
Date: Sun, 01 Sep 2024 00:35:53 +0000
Message-ID: <338698.rc1739940051@nixpkgs.nixlore.dev>
In-Reply-To: <338698.patch.c3b6ef74172e@nixpkgs.nixlore.dev>
References: <338698@nixpkgs.nixlore.dev> <338698.patch.c3b6ef74172e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338698#discussion_r1739940051
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netfetch/package.nix b/pkgs/by-name/ne/netfetch/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mv $out/bin/backend $out/bin/$pname
> +    installShellCompletion --cmd $pname \
> +      --bash <($out/bin/$pname completion bash) \
> +      --fish <($out/bin/$pname completion fish) \
> +      --zsh <($out/bin/$pname completion zsh)
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

#292468
