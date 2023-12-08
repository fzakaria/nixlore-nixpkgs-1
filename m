From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Fri, 08 Dec 2023 09:07:11 +0000
Message-ID: <261266.rc1420141169@nixpkgs.nixlore.dev>
In-Reply-To: <261266.patch.b063d25df60d@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev> <261266.patch.b063d25df60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#discussion_r1420141169
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/providers/bind/default.nix b/pkgs/tools/networking/octodns/providers/bind/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    dnspython
> +  ];
> +
> +  env.OCTODNS_RELEASE = 1;
> +
> +  pythonImportsCheck = [ "octodns_bind" ];
> +
> +  doCheck = true;

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
  ];
```
