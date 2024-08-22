From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Thu, 22 Aug 2024 21:57:30 +0000
Message-ID: <336611.rc1727968599@nixpkgs.nixlore.dev>
In-Reply-To: <336611.r2255868472@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.r2255868472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1727968599
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/wiseunpacker/default.nix b/pkgs/tools/archivers/wiseunpacker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # Rename to something sensible
> +  postFixup = ''
> +    mv "$out/bin/Test" "$out/bin/WiseUnpacker"
> +  '';
> +
> +  nugetDeps = ./deps.nix;
> +
> +  projectFile = "Test/Test.csproj";

Should this be using the main project file, and specifying Test.csproj as `testProjectFile?
