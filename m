From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensearch: link plugins from opensearch package
Date: Fri, 03 Nov 2023 11:22:13 +0000
Message-ID: <265193.rc1381528368@nixpkgs.nixlore.dev>
In-Reply-To: <265193.patch.aca76b750da3@nixpkgs.nixlore.dev>
References: <265193@nixpkgs.nixlore.dev> <265193.patch.aca76b750da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265193#discussion_r1381528368
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -186,6 +198,13 @@ in
>                shopt -s inherit_errexit
>  
>                # Install plugins
> +
> +              # remove plugins directory iff it is empty.

```suggestion
              # remove plugins directory if it is empty.
```
