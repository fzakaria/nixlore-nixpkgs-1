From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Sun, 24 Mar 2024 17:03:05 +0000
Message-ID: <291640.rc1536864042@nixpkgs.nixlore.dev>
In-Reply-To: <291640.r1956606712@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.r1956606712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1536864042
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
> @@ -22,10 +21,18 @@ let
>    libraryPath = lib.makeLibraryPath runtimeDeps;
>  in
>  {
> +  # Why we are not using propagatedBuildInputs for dotnet-sdk? That is because

I don't think we need this comment.  It's fine if you describe this in the PR.
