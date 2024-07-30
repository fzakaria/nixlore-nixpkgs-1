From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.fish-you-should-use: init at 0-unstable-2022-02-13
Date: Tue, 30 Jul 2024 06:45:51 +0000
Message-ID: <318939.rc1696399160@nixpkgs.nixlore.dev>
In-Reply-To: <318939.patch.3b957cfd41cb@nixpkgs.nixlore.dev>
References: <318939@nixpkgs.nixlore.dev> <318939.patch.3b957cfd41cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318939#discussion_r1696399160
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fish-you-should-use.nix b/pkgs/shells/fish/plugins/fish-you-should-use.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "a332823512c0b51e71516ebb8341db0528c87926";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "A fish plugin that reminds you to use your aliases";

Description should not start with an indefinite article (See [meta.description](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes))

```suggestion
    description = "Fish plugin that reminds you to use your aliases";
```
