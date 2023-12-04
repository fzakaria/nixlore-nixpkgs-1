From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kor: initial at 0.3.0
Date: Mon, 04 Dec 2023 00:00:57 +0000
Message-ID: <267199.rc1413245283@nixpkgs.nixlore.dev>
In-Reply-To: <267199.patch.c8b52e55f76f@nixpkgs.nixlore.dev>
References: <267199@nixpkgs.nixlore.dev> <267199.patch.c8b52e55f76f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267199#discussion_r1413245283
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kor/package.nix b/pkgs/by-name/ko/kor/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-emijYJL054UCOAUobspDqSc7LuQjUjT2E/rQKqJDvA8=";
> +  };
> +
> +  vendorHash = "sha256-iAqptugku3qX6e45+YYf1bU9j2YntNQj82vR04bFMOQ=";
> +
> +  # ```console
> +  # kor> slack_test.go:59: Expected no error, got failed to create output file: open /homeless-shelter/kor-scan-results.txt: no such file or directory
> +  # ```

```suggestion
```
