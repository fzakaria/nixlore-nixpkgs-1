From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mamba-cpp: init at 2.0.5
Date: Tue, 29 Oct 2024 07:44:13 +0000
Message-ID: <352030.rc1820280495@nixpkgs.nixlore.dev>
In-Reply-To: <352030.patch.b53b83ac9a98@nixpkgs.nixlore.dev>
References: <352030@nixpkgs.nixlore.dev> <352030.patch.b53b83ac9a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352030#discussion_r1820280495
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mamba-cpp/package.nix b/pkgs/by-name/ma/mamba-cpp/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mamba-cpp";
> +  version = "2.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mamba-org";
> +    repo = "mamba";
> +    rev = "micromamba-" + version;

```suggestion
    rev = "micromamba-${version}";
```
