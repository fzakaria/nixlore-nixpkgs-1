From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Mon, 11 Mar 2024 20:24:09 +0000
Message-ID: <286134.rc1520386937@nixpkgs.nixlore.dev>
In-Reply-To: <286134.rc1518490200@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.rc1518490200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1520386937
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bililiverecorder/default.nix b/pkgs/servers/bililiverecorder/default.nix
> @@ -2,15 +2,15 @@
> [...]
>    pname = "bililiverecorder";
>  
> -  dotnet = with dotnetCorePackages; combinePackages [
> -    runtime_6_0
> -    aspnetcore_6_0
> +  dotnet = with dotnetPackages_6; combinePackages [
> +    runtime
> +    aspnetcore

Yeah, that's my understanding.
