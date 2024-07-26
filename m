From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Fri, 26 Jul 2024 03:33:10 +0000
Message-ID: <323696.rc1692444630@nixpkgs.nixlore.dev>
In-Reply-To: <323696.patch.194f865bd43c@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.patch.194f865bd43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1692444630
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    install -Dm0644 ./contrib/lianad_config_example.toml $out/etc/liana/config.toml
> +  '';
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    mainProgram = "lianad";
> +    description = "A Bitcoin wallet leveraging on-chain timelocks for safety and recovery";

```suggestion
    description = "Bitcoin wallet leveraging on-chain timelocks for safety and recovery";
```
