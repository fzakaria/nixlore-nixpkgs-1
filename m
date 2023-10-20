From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flip: init at 1.2
Date: Fri, 20 Oct 2023 02:15:12 +0000
Message-ID: <262183.rc1366363067@nixpkgs.nixlore.dev>
In-Reply-To: <262183.patch.121a0a4c443f@nixpkgs.nixlore.dev>
References: <262183@nixpkgs.nixlore.dev> <262183.patch.121a0a4c443f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262183#discussion_r1366363067
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flip/package.nix b/pkgs/by-name/fl/flip/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "flip";
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "NVlabs";
> +    repo = "flip";
> +    rev = "8303adb2060d69423d040453995f4ad1a030a1cc";
> +    sha256 = "sha256-jSB79qOtnW/cjApIDcLRqGabnzCIwS7saA+aF1TcyV0=";

```suggestion
    hash = "sha256-jSB79qOtnW/cjApIDcLRqGabnzCIwS7saA+aF1TcyV0=";
```
