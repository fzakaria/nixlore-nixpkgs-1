From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desk-exec: init at 1.0.2
Date: Thu, 21 Nov 2024 13:00:21 +0000
Message-ID: <356280.rc1852019834@nixpkgs.nixlore.dev>
In-Reply-To: <356280.patch.14201d3a9d46@nixpkgs.nixlore.dev>
References: <356280@nixpkgs.nixlore.dev> <356280.patch.14201d3a9d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356280#discussion_r1852019834
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desk-exec/package.nix b/pkgs/by-name/de/desk-exec/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "desk-exec";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "AxerTheAxe";
> +    repo = pname;

```suggestion
    repo = "desk-exec";
```
