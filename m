From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Mon, 16 Oct 2023 04:18:40 +0000
Message-ID: <261266.rc1360086989@nixpkgs.nixlore.dev>
In-Reply-To: <261266@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#discussion_r1360086989
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/octodns-powerdns/default.nix b/pkgs/development/python-modules/octodns-powerdns/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    natsort
> +    octodns
> +    python-dateutil
> +    pyyaml
> +    requests
> +    six
> +    urllib3
> +  ];

```suggestion
  propagatedBuildInputs = [
    octodns
    requests
  ];
```
https://github.com/octodns/octodns-powerdns/blob/6caaf910f20f77142ec9a1ce6c7a2b8ac712caa2/setup.py#L58
