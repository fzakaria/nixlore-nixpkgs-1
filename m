From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deterministic-zip: init at 5.2.0
Date: Fri, 06 Dec 2024 15:16:09 +0000
Message-ID: <355559.rc1873495764@nixpkgs.nixlore.dev>
In-Reply-To: <355559.patch.0c87aed8aa26@nixpkgs.nixlore.dev>
References: <355559@nixpkgs.nixlore.dev> <355559.patch.0c87aed8aa26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355559#discussion_r1873495764
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deterministic-zip/package.nix b/pkgs/by-name/de/deterministic-zip/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-X github.com/timo-reymann/deterministic-zip/pkg/buildinfo.GitSha=${src.rev}"
> +    "-X github.com/timo-reymann/deterministic-zip/pkg/buildinfo.Version=${version}"
> +  ];
> +
> +  meta = {
> +    description = "Simple (almost drop-in) replacement for zip that produces deterministic files.";

```suggestion
    description = "Simple (almost drop-in) replacement for zip that produces deterministic files";
```
