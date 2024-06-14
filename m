From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Fri, 14 Jun 2024 13:30:20 +0000
Message-ID: <317258.rc1639834772@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1639834772
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      third_party/externals/angle2/include \
> +      third_party/skcms/**/*.h
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };
> +  meta = {

```suggestion
  passthru.updateScript = gitUpdater { };

  meta = {
```
