From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionbalance: init at 0.2.4
Date: Wed, 01 Oct 2025 07:25:00 +0000
Message-ID: <418363.rc2393688593@nixpkgs.nixlore.dev>
In-Reply-To: <418363.patch.4e11ddec246d@nixpkgs.nixlore.dev>
References: <418363@nixpkgs.nixlore.dev> <418363.patch.4e11ddec246d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418363#discussion_r2393688593
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    setuptools
> +  ];
> +
> +  meta = {
> +    description = "Tool for loadbalancing onion services";
> +    homepage = "https://github.com/torproject/onionbalance";
> +    changelog = "https://github.com/torproject/onionbalance/blob/${version}/docs/changelog.md";
> +    licence = lib.licences.gpl3Plus;

```suggestion
    license = lib.licences.gpl3Plus;
```
