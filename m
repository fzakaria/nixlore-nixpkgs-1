From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Mon, 28 Oct 2024 17:20:53 +0000
Message-ID: <344289.rc1819456841@nixpkgs.nixlore.dev>
In-Reply-To: <344289.patch.ed258c758cb4@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev> <344289.patch.ed258c758cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#discussion_r1819456841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "cranelift-bforest-0.108.1" = "sha256-WVRj6J7yXLFOsud9qKugmYja0Pe7AqZ0O2jgkOtHRg8=";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "Golem is an open source durable computing platform that makes it easy to build and deploy highly reliable distributed systems.";

```suggestion
    description = "Golem is an open source durable computing platform that makes it easy to build and deploy highly reliable distributed systems.";
    changelog = "https://github.com/golemcloud/golem/releases/tag/v${version}";
```
