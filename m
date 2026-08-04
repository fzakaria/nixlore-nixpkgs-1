From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 04 Aug 2026 10:31:36 +0000
Message-ID: <388939.rc3711507556@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r3711507556
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postal/package.nix b/pkgs/by-name/po/postal/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    owner = "postalserver";
> +    repo = "postal";
> +    tag = version;
> +    hash = "sha256-x00TGhJJRUoe/lPVPBDicZ+La1FU7OxkPUba/0/tx0I=";
> +  };
> +
> +  rubyEnv = bundlerEnv rec {
> +    name = "postal-env-${version}";

```suggestion
    pname = "postal-env";
    inherit (finalAttrs) version;
```
