From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: nixfmt output of nuget-to-nix
Date: Thu, 05 Dec 2024 20:13:55 +0000
Message-ID: <361579.rc1872013056@nixpkgs.nixlore.dev>
In-Reply-To: <361579.rc1871629300@nixpkgs.nixlore.dev>
References: <361579@nixpkgs.nixlore.dev> <361579.rc1871629300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361579#discussion_r1872013056
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
> @@ -31,6 +31,12 @@ buildDotnetModule rec {
>        --replace-fail 'net6.0' 'net8.0'
>    '';
>  
> +  preConfigureNuGet = ''

No worries.  We don't really have tools in place for making sure `fetch-deps` continues to work for a package.
