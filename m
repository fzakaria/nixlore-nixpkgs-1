From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbtemulator: init at 1.22.0
Date: Sat, 23 Mar 2024 11:40:58 +0000
Message-ID: <298044.rc1536619213@nixpkgs.nixlore.dev>
In-Reply-To: <298044.rc1536259079@nixpkgs.nixlore.dev>
References: <298044@nixpkgs.nixlore.dev> <298044.rc1536259079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298044#discussion_r1536619213
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbtemulator/package.nix b/pkgs/by-name/cb/cbtemulator/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "1.22.0";
> +
> +  src = (fetchFromGitHub {
> +    owner = "googleapis";
> +    repo = "google-cloud-go";
> +    rev = "bigtable/v${version}";
> +    hash = "sha256-eOi4QFthnmZb5ry/5L7wzr4Fy1pF/H07BzxOnXtmSu4=";
> +  }) + "/bigtable";

```
building '/nix/store/j46p6z7pyvwxzwcc992w5kmsldrw2xmb-cbtemulator-1.22.0-go-modules.drv' on 'ssh://root@box.flokli.de'...
copying 0 paths...
Running phase: unpackPhase
unpacking source archive /nix/store/fr9lkc63nviqcwy6s83i1pg53fqffh3h-source
source root is bigtable
chmod: cannot access 'bigtable': No such file or directory
```
