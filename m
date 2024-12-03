From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knock: init at 0.8
Date: Tue, 03 Dec 2024 18:04:06 +0000
Message-ID: <356740.rc1868183129@nixpkgs.nixlore.dev>
In-Reply-To: <356740.patch.bed6f9f48317@nixpkgs.nixlore.dev>
References: <356740@nixpkgs.nixlore.dev> <356740.patch.bed6f9f48317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356740#discussion_r1868183129
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knock/package.nix b/pkgs/by-name/kn/knock/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "knock";
> +  version = "0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "jvinet";
> +    repo = "knock";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
