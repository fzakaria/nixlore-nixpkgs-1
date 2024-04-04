From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Thu, 04 Apr 2024 10:21:05 +0000
Message-ID: <299451.rc1551404632@nixpkgs.nixlore.dev>
In-Reply-To: <299451.rc1551376873@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev> <299451.rc1551376873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#discussion_r1551404632
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsun/package.nix b/pkgs/by-name/up/upsun/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/platformsh/cli/releases/download/${version}/${pname}_${version}_linux_amd64.tar.gz";
> +    sha256 = "sha256-svEPMVY7r7pAoXwFIMYqCEduqR3Nkocaguf2nIGt+G8=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  preferLocalBuild = true;

I wasn't sure i've just taken the option from another pkgs
