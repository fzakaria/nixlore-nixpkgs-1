From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Fri, 14 Jun 2024 13:29:47 +0000
Message-ID: <317258.rc1639834065@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.63b0d8645b73@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.63b0d8645b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1639834065
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      install -Dm644 "$src"/doc"$size".png "$dst"/mimetypes/image-x-aseprite.png
> +    done
> +    # Delete unneeded artifacts of bundled libraries.
> +    rm -rf "$out"/{include,lib,man}
> +  '';
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +  meta = {

```suggestion
  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

  meta = {
```
