From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfipv6 - CloudFlare IPv6 DynDNS tool
Date: Wed, 23 Oct 2024 06:50:05 +0000
Message-ID: <321657.rc1811985110@nixpkgs.nixlore.dev>
In-Reply-To: <321657.patch.58b10361f900@nixpkgs.nixlore.dev>
References: <321657@nixpkgs.nixlore.dev> <321657.patch.58b10361f900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321657#discussion_r1811985110
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfipv6/package.nix b/pkgs/by-name/cf/cfipv6/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  nugetDeps = ./nuget-deps.nix;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/BorgGames/cfipv6";
> +    description = "DynDNS service for IPv6 and CloudFlare";
> +    mainProgram = "cfipv6";
> +    license = licenses.mit;

```suggestion
    license = licenses.unfree;
```
No license in the repository
