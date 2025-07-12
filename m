From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scuba: init at 2.14.0
Date: Sat, 12 Jul 2025 19:38:46 +0000
Message-ID: <424640.rc2202889203@nixpkgs.nixlore.dev>
In-Reply-To: <424640.patch.86b6ce2d5c33@nixpkgs.nixlore.dev>
References: <424640@nixpkgs.nixlore.dev> <424640.patch.86b6ce2d5c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424640#discussion_r2202889203
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +let
> +  version = "2.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "JonathonReinhart";
> +    repo = "scuba";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
