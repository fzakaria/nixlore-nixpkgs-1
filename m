From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flawz: init at 0.2.0
Date: Wed, 22 May 2024 07:51:35 +0000
Message-ID: <312751.rc1609469662@nixpkgs.nixlore.dev>
In-Reply-To: <312751.patch.8f31c8a21416@nixpkgs.nixlore.dev>
References: <312751@nixpkgs.nixlore.dev> <312751.patch.8f31c8a21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312751#discussion_r1609469662
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flawz/package.nix b/pkgs/by-name/fl/flawz/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Terminal UI for browsing CVEs";
> +    homepage = "https://github.com/orhun/flawz";
> +    changelog = "https://github.com/orhun/flawz/releases/tag/v${version}";
> +    license = with lib.licenses; [ mit asl20 ];
> +    mainProgram = "${pname}";

```suggestion
    mainProgram = "flawz";
```
