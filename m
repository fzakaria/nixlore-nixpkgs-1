From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geminicommit: init at 0.1.0, minipom: init at 0.9.4
Date: Wed, 04 Dec 2024 17:36:47 +0000
Message-ID: <331478.rc1870004584@nixpkgs.nixlore.dev>
In-Reply-To: <331478.patch.b9bf5190579f@nixpkgs.nixlore.dev>
References: <331478@nixpkgs.nixlore.dev> <331478.patch.b9bf5190579f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331478#discussion_r1870004584
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minipom/package.nix b/pkgs/by-name/mi/minipom/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      [
> +        AppKit
> +        CoreServices
> +        Security
> +        WebKit
> +      ]
> +    );
> +

```suggestion

  doCheck = false; # no tests

```
The test configuration takes quite some time to compile.
