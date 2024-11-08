From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: 4.5.4 -> 5.1.0
Date: Fri, 08 Nov 2024 16:05:10 +0000
Message-ID: <353561.c2465125482@nixpkgs.nixlore.dev>
In-Reply-To: <353561@nixpkgs.nixlore.dev>
References: <353561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353561#issuecomment-2465125482
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

       > Executing dotnetConfigureHook
       >   Determining projects to restore...
       >   Restored /build/source/GalaxyBudsClient.Platform.Linux/GalaxyBudsClient.Platform.Linux.csproj (in 626 ms).
       >   Restored /build/source/ThePBone.BlueZNet/ThePBone.BlueZNet.csproj (in 605 ms).
       >   Restored /build/source/GalaxyBudsClient.Platform/GalaxyBudsClient.Platform.csproj (in 605 ms).
       >   Restored /build/source/ThePBone.MprisClient/ThePBone.MprisClient.csproj (in 605 ms).
       >   Restored /build/source/GalaxyBudsClient.Generators/GalaxyBudsClient.Generators.csproj (in 682 ms).
       > /build/source/GalaxyBudsClient/GalaxyBudsClient.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Host.linux-x64. No packages exist with this id in source(s): _nix
       >   Failed to restore /build/source/GalaxyBudsClient/GalaxyBudsClient.csproj (in 1.54 sec).
       For full logs, run 'nix log /nix/store/cjgg2aznjh2zswgdf7xwrhsdlk3vr0w4-galaxy-buds-client-5.1.0.drv'.
