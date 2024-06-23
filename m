From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant-custom-components.spook: init at 3.0.1
Date: Sun, 23 Jun 2024 19:59:13 +0000
Message-ID: <322011.rc1650176263@nixpkgs.nixlore.dev>
In-Reply-To: <322011.patch.ca39b726c755@nixpkgs.nixlore.dev>
References: <322011@nixpkgs.nixlore.dev> <322011.patch.ca39b726c755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322011#discussion_r1650176263
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/spook/default.nix b/pkgs/servers/home-assistant/custom-components/spook/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sqlalchemy
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/frenck/spook/releases/tag/v${version}";
> +    description = "Toolbox for Home Assistant";
> +    homepage = "https://spook.boo/";
> +    license = "MIT";

```suggestion
    license = lib.licenses.mit
```
