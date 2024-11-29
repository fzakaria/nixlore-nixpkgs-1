From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: init at 1.39.0
Date: Fri, 29 Nov 2024 07:24:08 +0000
Message-ID: <356628.rc1863064285@nixpkgs.nixlore.dev>
In-Reply-To: <356628.patch.36a73cab5004@nixpkgs.nixlore.dev>
References: <356628@nixpkgs.nixlore.dev> <356628.patch.36a73cab5004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356628#discussion_r1863064285
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    description = "General-purpose cryptographic library maintained by the AWS Cryptography team for AWS and their customers";
> +    homepage = "https://github.com/aws/aws-lc";
> +    license = [
> +      lib.licenses.asl20 # or
> +      lib.licenses.isc
> +    ];
> +    maintainers = [ lib.maintainers.theoparis ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```
Does not cross compile to Windows
