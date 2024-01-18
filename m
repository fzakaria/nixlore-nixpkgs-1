From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unFTP: init at 0.14.5
Date: Thu, 18 Jan 2024 12:39:03 +0000
Message-ID: <281588.rc1457383942@nixpkgs.nixlore.dev>
In-Reply-To: <281588.rc1456420341@nixpkgs.nixlore.dev>
References: <281588@nixpkgs.nixlore.dev> <281588.rc1456420341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281588#discussion_r1457383942
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unftp/default.nix b/pkgs/servers/unftp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "unFTP";
> +  version = "0.14.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "bolcom";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-CPq4CH7reS5AI145l8U1nekm2MKnmoBfVqENR9QOKF4";

The "sha256-" part of the hash is already making it specific (:
