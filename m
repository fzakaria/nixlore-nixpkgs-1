From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-together: init at 0.1.0-alpha.26
Date: Fri, 12 Jan 2024 01:47:54 +0000
Message-ID: <280382.rc1449680859@nixpkgs.nixlore.dev>
In-Reply-To: <280382.patch.7b7cebb5650e@nixpkgs.nixlore.dev>
References: <280382@nixpkgs.nixlore.dev> <280382.patch.7b7cebb5650e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280382#discussion_r1449680859
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-together/package.nix b/pkgs/by-name/gi/git-together/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  OPENSSL_NO_VENDOR = true;
> +
> +  cargoHash = "sha256-mIkhXVuSgcsQf4be7NT0R8rkN9tdgim41gqjbq3ndPA=";
> +
> +  meta = with lib; {
> +    description = "Better commit attribution while pairing without messing with your git workflow";
> +    homepage = "https://github.com/kejadlen/git-together";
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
Sorry, forgot to mention this! As it is just one license this seems better.
