From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/spiped: init
Date: Mon, 21 Oct 2024 08:19:31 +0000
Message-ID: <350171.rc1808313138@nixpkgs.nixlore.dev>
In-Reply-To: <350171.patch.9d9341a72b29@nixpkgs.nixlore.dev>
References: <350171@nixpkgs.nixlore.dev> <350171.patch.9d9341a72b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350171#discussion_r1808313138
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -928,6 +928,7 @@ in {
>    sourcehut = handleTest ./sourcehut {};
>    spacecookie = handleTest ./spacecookie.nix {};
>    spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark {};
> +  spiped = handleTest ./spiped.nix {};

Required:
```suggestion
  spiped = runTest ./spiped.nix;
```
