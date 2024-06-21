From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.12.4-alpha
Date: Fri, 21 Jun 2024 16:58:05 +0000
Message-ID: <302886.rc1649216949@nixpkgs.nixlore.dev>
In-Reply-To: <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
References: <302886@nixpkgs.nixlore.dev> <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302886#discussion_r1649216949
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-terminal/default.nix b/pkgs/applications/blockchains/lightning-terminal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  postInstall = ''
> +    cp -r $out/bin/* $out/
> +    ls $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "An all-in-one Lightning node management tool that includes LND, Loop, Pool, Faraday, and Tapd.";

```suggestion
    description = "All-in-one Lightning node management tool that includes LND, Loop, Pool, Faraday, and Tapd";
```
