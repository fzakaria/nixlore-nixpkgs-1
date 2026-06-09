From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNugetDeps: unescape url encoded paths
Date: Tue, 09 Jun 2026 00:01:46 +0000
Message-ID: <337096.c4654646893@nixpkgs.nixlore.dev>
In-Reply-To: <337096@nixpkgs.nixlore.dev>
References: <337096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337096#issuecomment-4654646893
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still needed? Looks like the edited logic has now been migrated to the `unpackNupkg()` function in  `pkgs/development/compilers/dotnet/nuget-package-hook.sh`
