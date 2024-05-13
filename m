From: "Flaaaa" <Flaaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Mon, 13 May 2024 15:34:29 +0000
Message-ID: <285941.c2108027324@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2108027324
X-GitHub-Login: Flaaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You also need to modify the hash in fetchFromGithub (the way I do it, correct me if im wrong, is delete the hash, start a build then paste in whatever it finds but there is a chance that is a terrible way to do it lol)

Thank you so much for the quick response! That actually worked and it starts compiling. Sadly I get the following error message: 
> /build/source/modules/mono/editor/GodotTools/GodotTools.OpenVisualStudio/GodotTools.OpenVisualStudio.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Host.win-x86. No packages exist with this id in source(s): godot4-mono-deps [/build/source/modules/mono/editor/GodotTools/GodotTools.sln]
       >   Restored /build/source/modules/mono/editor/GodotTools/GodotTools.Shared/GodotTools.Shared.csproj (in 179 ms).
       >   Restored /build/source/modules/mono/editor/GodotTools/GodotTools.Core/GodotTools.Core.csproj (in 179 ms).
       >   Failed to restore /build/source/modules/mono/editor/GodotTools/GodotTools.OpenVisualStudio/GodotTools.OpenVisualStudio.csproj (in 126 ms).
       >   Failed to restore /build/source/modules/mono/editor/Godot.NET.Sdk/Godot.SourceGenerators/Godot.SourceGenerators.csproj (in 389 ms).
       >   Restored /build/source/modules/mono/editor/GodotTools/GodotTools.IdeMessaging/GodotTools.IdeMessaging.csproj (in 474 ms).
       >   Restored /build/source/modules/mono/editor/GodotTools/GodotTools.BuildLogger/GodotTools.BuildLogger.csproj (in 1.06 sec).
       >   Restored /build/source/modules/mono/editor/GodotTools/GodotTools.ProjectEditor/GodotTools.ProjectEditor.csproj (in 1.86 sec).
       >   Restored /build/source/modules/mono/editor/GodotTools/GodotTools/GodotTools.csproj (in 1.87 sec).

I had no luck debugging, but I will try again later today.
