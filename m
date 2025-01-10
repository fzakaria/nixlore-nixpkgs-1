From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchy: init at 1.2.7
Date: Fri, 10 Jan 2025 23:02:16 +0000
Message-ID: <372709.rc1911632853@nixpkgs.nixlore.dev>
In-Reply-To: <372709.patch.e42aef481830@nixpkgs.nixlore.dev>
References: <372709@nixpkgs.nixlore.dev> <372709.patch.e42aef481830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372709#discussion_r1911632853
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patchy/package.nix b/pkgs/by-name/pa/patchy/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Patchy makes it easy to maintain personal forks";
> +    longDescription = ''
> +      Patchy makes it easy to declaratively manage personal forks by
> +      automatically merging pull request of your liking to have more
> +      features.
> +    '';
> +    homepage = "https://github.com/nik-rev/patchy";

```suggestion
    homepage = "https://github.com/nik-rev/patchy";
    changelog = "https://github.com/nik-rev/patchy/releases/tag/v${version}";
```
