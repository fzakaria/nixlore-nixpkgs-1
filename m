From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pshash: init at 0.1.14.6
Date: Wed, 12 Mar 2025 21:30:49 +0000
Message-ID: <371852.rc1992323216@nixpkgs.nixlore.dev>
In-Reply-To: <371852.patch.68937e3e06ec@nixpkgs.nixlore.dev>
References: <371852@nixpkgs.nixlore.dev> <371852.patch.68937e3e06ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371852#discussion_r1992323216
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +haskellPackages.mkDerivation rec {
> +  pname = "pshash";
> +  version = "0.1.14.5";
> +  src = fetchFromGitHub {
> +    owner = "thornoar";
> +    repo = "pshash";
> +    rev = "v${version}";
> +    hash = "sha256-CPvGoB8kavnLWSY131M5t8c12Mnji5wCVUVmcPOLwRo=";

```suggestion
    tag = "v${version}";
    hash = "sha256-b8cKdYExy88N6xFBT8duWpiXB+1M7bgGEVb2DKBqVUU=";
```
`tag` to avoid accidentally fetching a branch. And I got a different hash ^
