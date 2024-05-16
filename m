From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] platformsh: 4.17.0 -> 5.0.13
Date: Thu, 16 May 2024 14:21:43 +0000
Message-ID: <309681.rc1603463620@nixpkgs.nixlore.dev>
In-Reply-To: <309681.patch.9dc8e17e9702@nixpkgs.nixlore.dev>
References: <309681@nixpkgs.nixlore.dev> <309681.patch.9dc8e17e9702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309681#discussion_r1603463620
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
> @@ -1,34 +1,63 @@
> [...]
> +    tests.version = testers.testVersion {
> +      inherit (finalAttrs) version;
> +      package = platformsh;
> +    };
> +  };
> +
>    meta = {
> +    description = "The unified tool for managing your Platform.sh services from the command line.";

```suggestion
    description = "The unified tool for managing your Platform.sh services from the command line";
```
