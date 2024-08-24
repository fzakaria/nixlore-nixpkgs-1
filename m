From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Sat, 24 Aug 2024 04:56:25 +0000
Message-ID: <336611.rc1729741218@nixpkgs.nixlore.dev>
In-Reply-To: <336611.rc1727969527@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.rc1727969527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1729741218
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/wiseunpacker/default.nix b/pkgs/tools/archivers/wiseunpacker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-APbfo2D/p733AwNNByu5MvC9LA8WW4mAzq6t2w/YNrs=";
> +  };
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +
> +  dotnetInstallFlags = [ "-f net8.0" ];

Ah ok sounds good, sorry I'm not that familiar with C#, but this change works on my end too.
