From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voidmap: init at 1.1.5-unstable-2023-09-13
Date: Wed, 03 Apr 2024 12:17:04 +0000
Message-ID: <300804.rc1549620181@nixpkgs.nixlore.dev>
In-Reply-To: <300804@nixpkgs.nixlore.dev>
References: <300804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300804#discussion_r1549620181
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/voidmap/default.nix b/pkgs/applications/misc/voidmap/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "void";
> +  version = "1.1.5-unstable-2023-09-13";
> +
> +  src = fetchFromGitHub {
> +    owner = "void-rs";
> +    repo = pname;

```suggestion
    repo = "void";
```
