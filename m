From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] omenrgb: init at rebase-16.5
Date: Fri, 08 Aug 2025 19:10:36 +0000
Message-ID: <423745.rc2263813473@nixpkgs.nixlore.dev>
In-Reply-To: <423745.patch.4b5146dd8a0f@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev> <423745.patch.4b5146dd8a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745#discussion_r2263813473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hp-omen-wmi/default.nix b/pkgs/os-specific/linux/hp-omen-wmi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "hp-omen-wmi";
> +  version = "rebase-6.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "ranisalt";
> +    repo = "hp-omen-linux-module";
> +    rev = "${version}";

```suggestion
    tag = "${version}";
```
use tag for a tag
