From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Wed, 31 Jul 2024 01:07:16 +0000
Message-ID: <318647.rc1697768130@nixpkgs.nixlore.dev>
In-Reply-To: <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1697768130
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,87 +1,87 @@
> [...]
>      rev = "v${version}";
>      fetchSubmodules = true;
> -    hash = "sha256-FzQphMhiC1g+6qmk/R1v4rq2ldy35NcaWm0RR1UlwLA=";
> +    hash = "sha256-NQUHvMGFeexy/EYvEwZrXUHAAuBqA3fyGm7FYjXTq6s=";
>    };
>  
> -  projectFile = "NexusMods.App.sln";
> +  projectFile = "src/NexusMods.App/NexusMods.App.csproj";

I noticed that making this change stops all the `dotnet test` tests from running.  Perhaps this change can be removed once https://github.com/NixOS/nixpkgs/pull/327651 is in?
