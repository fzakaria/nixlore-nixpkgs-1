From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Sun, 09 Jun 2024 17:38:41 +0000
Message-ID: <309156.rc1632358092@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1632358092
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -115,6 +115,7 @@ in {
>    akkoma = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix {};
>    akkoma-confined = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix { confined = true; };
>    alice-lg = handleTest ./alice-lg.nix {};
> +  alist = handleTest ./alist.nix {};

```suggestion
  alist = runTest ./alist.nix;
```
