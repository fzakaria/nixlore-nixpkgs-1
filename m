From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Mon, 20 May 2024 21:12:12 +0000
Message-ID: <312900.rc1607297355@nixpkgs.nixlore.dev>
In-Reply-To: <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1607297355
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "IMSProg";
> +  version = "1.3.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "bigbigmdm";
> +    repo = "IMSProg";
> +    rev = "v" + version;

```suggestion
    rev = "refs/tags/v${version}";
```
Including the full ref is often preferred.
