From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 13:35:32 +0000
Message-ID: <301010.rc1554587655@nixpkgs.nixlore.dev>
In-Reply-To: <301010.rc1554479651@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.rc1554479651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554587655
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  projectFile = [ "smtp4dev.sln" ];
> +  nugetDeps = ./deps.nix;
> +
> +  executables = [ "Rnwood.Smtp4dev" ];
> +
> +  patchPhase = ''
> +    substituteInPlace Rnwood.Smtp4dev/Rnwood.Smtp4dev.csproj  --replace '$(SkipClientApp)' 'true'

I've updated this PR, the last commit adds you as a coauthor. I like it more the way you did it regarding the webgui in the end.
