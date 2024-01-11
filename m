From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-together: init at 0.1.0-alpha.26
Date: Thu, 11 Jan 2024 23:55:38 +0000
Message-ID: <280382.rc1449552718@nixpkgs.nixlore.dev>
In-Reply-To: <280382@nixpkgs.nixlore.dev>
References: <280382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280382#discussion_r1449552718
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-together/default.nix b/pkgs/applications/version-management/git-together/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    export OPENSSL_LIB_DIR="${openssl.out}/lib"
> +  '';
> +
> +  cargoHash = "sha256-mIkhXVuSgcsQf4be7NT0R8rkN9tdgim41gqjbq3ndPA=";
> +
> +  meta = with lib; {
> +    description =
> +      "Better commit attribution while pairing without messing with your git workflow.";

```suggestion
    description = "Better commit attribution while pairing without messing with your git workflow";
```
