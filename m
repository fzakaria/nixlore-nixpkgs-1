From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.7.8
Date: Fri, 22 Nov 2024 10:05:58 +0000
Message-ID: <347630.rc1853665671@nixpkgs.nixlore.dev>
In-Reply-To: <347630.patch.41e54e13accb@nixpkgs.nixlore.dev>
References: <347630@nixpkgs.nixlore.dev> <347630.patch.41e54e13accb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347630#discussion_r1853665671
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"

```suggestion
    "PREFIX=${placeholder "out"}"
```
