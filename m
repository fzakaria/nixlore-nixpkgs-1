From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.macos: init at 7.0.0
Date: Fri, 28 Mar 2025 09:02:39 +0000
Message-ID: <391656.rc2018186647@nixpkgs.nixlore.dev>
In-Reply-To: <391656.patch.dff803157e8f@nixpkgs.nixlore.dev>
References: <391656@nixpkgs.nixlore.dev> <391656.patch.dff803157e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391656#discussion_r2018186647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/macos.nix b/pkgs/shells/fish/plugins/macos.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "fish-macos";
> +    tag = "v${version}";
> +    hash = "sha256-o5VBeoA62KRDcnJXdXzllF1FMaSLMW1rxhaRC4rzWrg=";
> +  };
> +
> +  meta = with lib; {
> +    description = "MacOS functions for Fish";
> +    homepage = "https://github.com/halostatue/fish-macos";

```suggestion
    homepage = "https://github.com/halostatue/fish-macos";
    changelog = "https://github.com/halostatue/fish-macos/blob/v${version}/CHANGELOG.md";
```
