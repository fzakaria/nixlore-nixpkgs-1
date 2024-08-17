From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changeme: init at 1.2.3
Date: Sat, 17 Aug 2024 09:39:05 +0000
Message-ID: <325188.rc1720748550@nixpkgs.nixlore.dev>
In-Reply-To: <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
References: <325188@nixpkgs.nixlore.dev> <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325188#discussion_r1720748550
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changeme/package.nix b/pkgs/by-name/ch/changeme/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    responses
> +    cerberus
> +    mock-ssh-server
> +    jinja2
> +    logutils
> +    lxml
> +    netaddr
> +    nose

```suggestion
```
`nose` is a test dependency, and it should not be added to inputs.
see https://github.com/NixOS/nixpkgs/issues/326513
