From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Fri, 07 Feb 2025 04:02:13 +0000
Message-ID: <369574.rc1945923018@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1945923018
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gpu-screen-recorder-notification";
> +  version = "1.0.2";
> +
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";
> +    rev = version;
> +    hash = "sha256-5IcBnhkSP7Szix77hNFS0a0/JoDVxvfWrrx+VcrYV6c=";

```suggestion
    hash = "sha256-FDN1OdhN9V6I9/Z1V17YSKUqcp9yz7jpsTJqmoLBfrQ=";
```
