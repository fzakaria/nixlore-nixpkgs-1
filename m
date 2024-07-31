From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghidra-extensions.ret-sync: init at unstable-2024-05-29
Date: Wed, 31 Jul 2024 23:30:10 +0000
Message-ID: <315672.rc1699210291@nixpkgs.nixlore.dev>
In-Reply-To: <315672.patch.acc5bfc38dbc@nixpkgs.nixlore.dev>
References: <315672@nixpkgs.nixlore.dev> <315672.patch.acc5bfc38dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315672#discussion_r1699210291
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/lightkeeper/default.nix b/pkgs/tools/security/ghidra/extensions/lightkeeper/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  mitmCache = gradle.fetchDeps {
> +    pkg = lightkeeper;
> +    data = ./deps.json;
> +  };
> +  meta = {
> +    description = "A port of the Lighthouse plugin to GHIDRA.";
> +    homepage = "https://github.com/WorksButNotTested/lightkeeper";
> +    license = "unkown";

```suggestion
    license = lib.licenses.apl20;
```
