From: "amackillop" <amackillop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AssettoServer 0.0.54
Date: Sat, 28 Sep 2024 17:17:04 +0000
Message-ID: <304103.c2380838981@nixpkgs.nixlore.dev>
In-Reply-To: <304103@nixpkgs.nixlore.dev>
References: <304103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304103#issuecomment-2380838981
X-GitHub-Login: amackillop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and squashed with formatting. Although, I am having trouble building locally now
```
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/AssettoServer/AssettoServer.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Host.win-x64. No packages exist with this id in source(s): _nix
  Restored /build/source/AssettoServer.Shared/AssettoServer.Shared.csproj (in 185 ms).
  Failed to restore /build/source/AssettoServer/AssettoServer.csproj (in 241 ms).
```
