From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amneziawg-go: init at 0.2.12
Date: Thu, 22 Aug 2024 09:53:20 +0000
Message-ID: <331574.rc1726739807@nixpkgs.nixlore.dev>
In-Reply-To: <331574.patch.75775507721e@nixpkgs.nixlore.dev>
References: <331574@nixpkgs.nixlore.dev> <331574.patch.75775507721e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331574#discussion_r1726739807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amneziawg-go/package.nix b/pkgs/by-name/am/amneziawg-go/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = amneziawg-go;
> +      version = "v${version}";
> +    };

That fails in ofborg

```
Version string 'v0.2.12' not found!
The output was:
amneziawg-go 0.0.20230223
Userspace AmneziaWG daemon for linux-amd64.
Information available at https://amnezia.org
```
