From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmpwn: init at 0.97b
Date: Sun, 05 Nov 2023 16:34:51 +0000
Message-ID: <265630.rc1382606597@nixpkgs.nixlore.dev>
In-Reply-To: <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
References: <265630@nixpkgs.nixlore.dev> <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265630#discussion_r1382606597
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmpwn/package.nix b/pkgs/by-name/sn/snmpwn/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "snmpwn";
> +  version = "0.97b";
> +  src = builtins.fetchGit {
> +    url = "https://github.com/hatlord/snmpwn";
> +    rev = "0dee1d02e1d24159664ad56533a081f0039a68bf";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "hatlord";
    repo = "snmpwn";
    rev = "0dee1d02e1d24159664ad56533a081f0039a68bf";
    hash = "....";
  };
```
