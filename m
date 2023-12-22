From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrupter: init at 1.0
Date: Fri, 22 Dec 2023 15:55:42 +0000
Message-ID: <268382.rc1435180877@nixpkgs.nixlore.dev>
In-Reply-To: <268382.patch.0438b1bb65ca@nixpkgs.nixlore.dev>
References: <268382@nixpkgs.nixlore.dev> <268382.patch.0438b1bb65ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268382#discussion_r1435180877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corrupter/package.nix b/pkgs/by-name/co/corrupter/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  # There are no tests available for this package.
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Simple image glitcher suitable for producing lockscreens.";

```suggestion
    description = "Simple image glitcher suitable for producing lockscreens";
```
`description` can not end in punctuation.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
