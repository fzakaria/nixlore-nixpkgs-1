From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] svndumpsanitizer: init at 2.0.7
Date: Thu, 22 Feb 2024 19:13:56 +0000
Message-ID: <282398.rc1499779840@nixpkgs.nixlore.dev>
In-Reply-To: <282398.patch.4fe80b57e386@nixpkgs.nixlore.dev>
References: <282398@nixpkgs.nixlore.dev> <282398.patch.4fe80b57e386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282398#discussion_r1499779840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svndumpsanitizer/package.nix b/pkgs/by-name/sv/svndumpsanitizer/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "svndumpsanitizer";
> +  version = "2.0.7";
> +  src = fetchFromGitHub {
> +    owner = "dsuni";
> +    repo = "svndumpsanitizer";
> +    rev = "cbf917c000ee42fbb31a8667014a4357bbfdd6a6";

```suggestion
    # https://github.com/dsuni/svndumpsanitizer/issues/22
    rev = "cbf917c000ee42fbb31a8667014a4357bbfdd6a6";
```
