From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earbuds: init at 0.1.9-unstable-2024-06-28
Date: Mon, 04 Nov 2024 01:59:24 +0000
Message-ID: <351860.rc1827124750@nixpkgs.nixlore.dev>
In-Reply-To: <351860.patch.54d6c4b15470@nixpkgs.nixlore.dev>
References: <351860@nixpkgs.nixlore.dev> <351860.patch.54d6c4b15470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351860#discussion_r1827124750
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      --zsh <($out/bin/earbuds --generate zsh)
> +  '';
> +
> +  meta = {
> +    description = "Free CLI tool to control your Galaxy Buds";
> +    homepage = "https://github.com/JojiiOfficial/LiveBudsCli";
> +    changelog = "https://github.com/JojiiOfficial/LiveBudsCli/releases";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
https://github.com/JojiiOfficial/LiveBudsCli/blob/df46706e44fa9e7de355b11eab4cc850efe968a3/Cargo.toml#L8
