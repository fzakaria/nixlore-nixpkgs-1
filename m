From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 21 Oct 2024 00:32:08 +0000
Message-ID: <332296.rc1807983111@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1807983111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    boost
> +    libnetfilter_queue
> +    libnfnetlink
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp ${src}/script/otbr-firewall $out/bin/

```suggestion
    cp ./script/otbr-firewall $out/bin/
```
