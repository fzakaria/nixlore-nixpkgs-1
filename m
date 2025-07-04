From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ory hydra: init at 2.3.0
Date: Fri, 04 Jul 2025 02:38:00 +0000
Message-ID: <393364.rc2184168619@nixpkgs.nixlore.dev>
In-Reply-To: <393364.patch.1230a3682e3c@nixpkgs.nixlore.dev>
References: <393364@nixpkgs.nixlore.dev> <393364.patch.1230a3682e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393364#discussion_r2184168619
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "-w"
> +    "-X github.com/ory/hydra/v2/driver/config.Version=${version}"
> +    "-X github.com/ory/hydra/v2/driver/config.Commit=${src.tag}"
> +  ];
> +
> +  meta = {
> +    description = "Open-source identity and access proxy that authorizes HTTP requests based on sets of rules";
> +    homepage = "https://www.ory.sh/hydra/";

add changelog

```suggestion
    homepage = "https://www.ory.sh/hydra/";
    changelog = "https://github.com/ory/hydra/releases/tag/v${version}";
```
