From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 17:05:51 +0000
Message-ID: <317258.rc1638586633@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.63b0d8645b73@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.63b0d8645b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1638586633
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +# https://dev.aseprite.org/2016/09/01/new-source-code-license/
> +# Consider supporting the developer: https://aseprite.org/#buy
> +
> +clangStdenv.mkDerivation (finalAttrs: {
> +  pname = "aseprite";
> +  version = "1.3.7";
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

```suggestion
  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
```
Move `passthru.updateScript` to just before meta.
