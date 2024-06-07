From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfind: init at 0.4.0
Date: Fri, 07 Jun 2024 21:04:36 +0000
Message-ID: <317742.rc1631689919@nixpkgs.nixlore.dev>
In-Reply-To: <317742.patch.57597e7e5b5b@nixpkgs.nixlore.dev>
References: <317742@nixpkgs.nixlore.dev> <317742.patch.57597e7e5b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317742#discussion_r1631689919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zf/zfind/package.nix b/pkgs/by-name/zf/zfind/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "zfind";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "laktak";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-KAkMoCanflMNiAQLyA7yHdcxjlgigpL/naHrvFPbDd0=";

```suggestion
    hash = "sha256-KAkMoCanflMNiAQLyA7yHdcxjlgigpL/naHrvFPbDd0=";
```
