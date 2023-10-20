From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Fri, 20 Oct 2023 18:13:18 +0000
Message-ID: <262347.rc1367356231@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367356231
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -0,0 +1,251 @@
> [...]
> +        lib.mdDoc ''
> +          Use socket-activation to start incus.service. Enabling this option
> +          will stop the service from starting automatically on boot.
> +        ''
> +      );
> +
> +      startTimeout = lib.mkOption {
> +        type = lib.types.int;

```suggestion
        type = lib.types.ints.unsigned;
```
