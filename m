From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added dotnet-ef - the core tool of .NET Entity Framework
Date: Tue, 03 Dec 2024 23:57:38 +0000
Message-ID: <361198.rc1868515852@nixpkgs.nixlore.dev>
In-Reply-To: <361198.patch.483129311207@nixpkgs.nixlore.dev>
References: <361198@nixpkgs.nixlore.dev> <361198.patch.483129311207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361198#discussion_r1868515852
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotnet-ef/package.nix b/pkgs/by-name/do/dotnet-ef/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +buildDotnetGlobalTool {
> +  pname = "dotnet-ef";
> +  version = "9.0.0";
> +
> +  nugetHash = "sha256-/Ru/H2WXX/SCqF2s0M1DJkaw+6Nikm+ccrveqiOXggA=";
> +
> +  meta = with lib; {

`with lib` is deprecated #208242
