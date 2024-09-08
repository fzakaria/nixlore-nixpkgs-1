From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 06:27:37 +0000
Message-ID: <276662.rc1749100225@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1749093163@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1749093163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749100225
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  pname = "blivet";
> +  version = "3.10.1";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "storaged-project";
> +    repo = pname;
> +    rev = "${pname}-${version}";

I am looking at other definitions in nixpkgs and it seems that most use `${pname}` in this circumstance. Would you mind explaining why repeating the package name here is an improvement even though it doesn't seem to be common practice currently?
