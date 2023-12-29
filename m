From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 02:13:16 +0000
Message-ID: <277394.rc1437950499@nixpkgs.nixlore.dev>
In-Reply-To: <277394.patch.4892d1050416@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.patch.4892d1050416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1437950499
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/naked/default.nix b/pkgs/development/python-modules/naked/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  preCheck =''
> +    cd tests
> +
> +    PATH=$PATH:$out/bin
> +  '';
> +
> +  propagatedBuildInputs = [ requests ];

```suggestion
  propagatedBuildInputs = [
    requests
    pyyaml
  ];
```
https://github.com/chrissimpkins/naked/blob/ec4dd7af6c460a6f3c9835fa3a49bb4067045edc/setup.py#L46
