From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrouter: init
Date: Mon, 17 Mar 2025 13:27:08 +0000
Message-ID: <390619.rc1998731422@nixpkgs.nixlore.dev>
In-Reply-To: <390619.patch.1275cec70089@nixpkgs.nixlore.dev>
References: <390619@nixpkgs.nixlore.dev> <390619.patch.1275cec70089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390619#discussion_r1998731422
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlsrouter/package.nix b/pkgs/by-name/tl/tlsrouter/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "tlsrouter";
> +  rev = "c4b9df066048ad2ab5c32235362fa94444a24ebe";
> +  version = "${builtins.substring 0 6 rev}";
> +
> +  src = fetchFromGitHub {
> +    owner = "inetaf";
> +    repo = "tcpproxy";
> +    rev = rev;

```suggestion
    inherit rev;
```
