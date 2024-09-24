From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Tue, 24 Sep 2024 08:15:43 +0000
Message-ID: <343001.rc1772878307@nixpkgs.nixlore.dev>
In-Reply-To: <343001.patch.6ce349124499@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev> <343001.patch.6ce349124499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#discussion_r1772878307
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +  ldflags = [
> +    "-extldflags '-static'"
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    $out/bin/tests

```
> /nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux/setup: line 1709: /nix/store/7wh6pciahg9nizi6fmnmpdc0psq9sh4r-ecapture-0.8.6/bin/tests: No such file or directory
```

See ofborg
