From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: init at 4.0.5
Date: Mon, 27 Nov 2023 11:39:06 +0000
Message-ID: <270395.rc1406036370@nixpkgs.nixlore.dev>
In-Reply-To: <270395.patch.791984bf189c@nixpkgs.nixlore.dev>
References: <270395@nixpkgs.nixlore.dev> <270395.patch.791984bf189c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270395#discussion_r1406036370
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = with lib; {
> +    description = "Unicode routines (UTF8, UTF16, UTF32): billions of characters per second";

```suggestion
    description = "Unicode validation and transcoding at billions of characters per second";
```

A better description imnsho.
