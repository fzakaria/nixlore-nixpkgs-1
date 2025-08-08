From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcagent: init at 0.1.0
Date: Fri, 08 Aug 2025 22:18:51 +0000
Message-ID: <422575.rc2264071385@nixpkgs.nixlore.dev>
In-Reply-To: <422575.patch.0db06a37df5c@nixpkgs.nixlore.dev>
References: <422575@nixpkgs.nixlore.dev> <422575.patch.0db06a37df5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422575#discussion_r2264071385
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcagent/package.nix b/pkgs/by-name/lc/lcagent/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    libsodium
> +  ];
> +  installFlags = [ "PREFIX=$(out)" ];
> +  doCheck = true;
> +
> +  meta = {
> +    changelog = "https://codeberg.org/librecast/lcagent/src/tag/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "lcagent is the Librecast multicast agent.";

```suggestion
    description = "Librecast multicast agent";
```
please see https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
