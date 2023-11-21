From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gosimports: init at 0.3.8
Date: Tue, 21 Nov 2023 07:08:40 +0000
Message-ID: <268867.rc1400110912@nixpkgs.nixlore.dev>
In-Reply-To: <268867@nixpkgs.nixlore.dev>
References: <268867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268867#discussion_r1400110912
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gosimports/default.nix b/pkgs/development/tools/gosimports/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "gosimports";
> +  version = "0.3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "rinchsan";
> +    repo = "gosimports";
> +    rev = "v${version}";
> +    sha256 = "sha256-xM1CGW8UB+VHN+2Rm6cF/1bOBVDeUG+6kxUxUcvP7FM=";

```suggestion
    hash = "sha256-xM1CGW8UB+VHN+2Rm6cF/1bOBVDeUG+6kxUxUcvP7FM=";
```
