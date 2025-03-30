From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.kanboard: migrate to runTest
Date: Sun, 30 Mar 2025 18:09:23 +0000
Message-ID: <393333.rc2020220456@nixpkgs.nixlore.dev>
In-Reply-To: <393333.patch.2ae4dff6ab13@nixpkgs.nixlore.dev>
References: <393333@nixpkgs.nixlore.dev> <393333.patch.2ae4dff6ab13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393333#discussion_r2020220456
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -592,7 +592,7 @@ in {
>    jotta-cli = handleTest ./jotta-cli.nix {};
>    k3s = handleTest ./k3s {};
>    kafka = handleTest ./kafka.nix {};
> -  kanboard = handleTest ./web-apps/kanboard.nix {};
> +  kanboard = runTest ./web-apps/kanboard.nix ;

```suggestion
  kanboard = runTest ./web-apps/kanboard.nix;
```
