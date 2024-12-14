From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sat, 14 Dec 2024 10:34:38 +0000
Message-ID: <362278.r2503784220@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#pullrequestreview-2503784220
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested one package: both json and nix fetch deps scripts work and builds with the generated deps file.

This PR will probably cause merge conflicts for 10 other (non-treewide) PRs, I think that's fine
- issue-365007.diff|3 col 1| --- a/pkgs/by-name/vr/vrcadvert/deps.nix
- issue-364325.diff|261 col 1| --- a/pkgs/by-name/to/tone/nuget-deps.nix
- issue-364200.diff|32 col 1| --- a/pkgs/servers/web-apps/kavita/nuget-deps.nix
- issue-363469.diff|211 col 1| --- a/pkgs/by-name/pa/parabolic/deps.nix
- issue-361232.diff|17 col 1| --- a/pkgs/by-name/wa/wasabibackend/deps.nix
- issue-358401.diff|45 col 1| --- a/pkgs/servers/web-apps/kavita/nuget-deps.nix
- issue-345209.diff|104 col 1| --- a/pkgs/tools/games/scarab/deps.nix
- issue-339220.diff|3 col 1| --- a/pkgs/by-name/so/sonarr/deps.nix
- issue-339370.diff|3 col 1| --- a/pkgs/by-name/be/beatsabermodmanager/deps.nix
- issue-310237.diff|22 col 1| --- a/pkgs/development/tools/azure-functions-core-tools/deps.nix

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
