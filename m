From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: init at 2.0.0-unstable-2024-12-25
Date: Thu, 05 Dec 2024 07:18:39 +0000
Message-ID: <301666.c2519434482@nixpkgs.nixlore.dev>
In-Reply-To: <301666@nixpkgs.nixlore.dev>
References: <301666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301666#issuecomment-2519434482
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg build failed on aarch64-linux
```
       > /nix/store/nrg6lg8ihkav4g129q37h4h7bminng0d-dotnet-sdk-8.0.403/sdk/8.0.403/Microsoft.Common.CurrentVersion.targets(5034,5): error MSB3021: Unable to copy file "/build/nuget.uWn0cQ/fallback/system.reactive/6.0.0/lib/net6.0/System.Reactive.dll" to "/bin/linux-arm64/Release/System.Reactive.dll". Access to the path '/bin/linux-arm64' is denied. [/build/source/UI/UI.csproj]
       > /nix/store/nrg6lg8ihkav4g129q37h4h7bminng0d-dotnet-sdk-8.0.403/sdk/8.0.403/Microsoft.Common.CurrentVersion.targets(5034,5): error MSB3021: Unable to copy file "/build/nuget.uWn0cQ/fallback/tmds.dbus.protocol/0.16.0/lib/net6.0/Tmds.DBus.Protocol.dll" to "/bin/linux-arm64/Release/Tmds.DBus.Protocol.dll". Access to the path '/bin/linux-arm64' is denied. [/build/source/UI/UI.csproj]
       > /nix/store/nrg6lg8ihkav4g129q37h4h7bminng0d-dotnet-sdk-8.0.403/sdk/8.0.403/Microsoft.Common.CurrentVersion.targets(5034,5): error MSB3021: Unable to copy file "/build/nuget.uWn0cQ/fallback/system.io.pipelines/6.0.0/lib/net6.0/System.IO.Pipelines.dll" to "/bin/linux-arm64/Release/System.IO.Pipelines.dll". Access to the path '/bin/linux-arm64' is denied. [/build/source/UI/UI.csproj]
       > /nix/store/nrg6lg8ihkav4g129q37h4h7bminng0d-dotnet-sdk-8.0.403/sdk/8.0.403/Microsoft.Common.CurrentVersion.targets(5034,5): error MSB3021: Unable to copy file "/build/nuget.uWn0cQ/fallback/harfbuzzsharp.nativeassets.linux/7.3.0.2/runtimes/linux-arm64/native/libHarfBuzzSharp.so" to "/bin/linux-arm64/Release/libHarfBuzzSharp.so". Access to the path '/bin/linux-arm64' is denied. [/build/source/UI/UI.csproj]
       > /nix/store/nrg6lg8ihkav4g129q37h4h7bminng0d-dotnet-sdk-8.0.403/sdk/8.0.403/Microsoft.Common.CurrentVersion.targets(5034,5): error MSB3021: Unable to copy file "/build/nuget.uWn0cQ/fallback/skiasharp.nativeassets.linux/2.88.8/runtimes/linux-arm64/native/libSkiaSharp.so" to "/bin/linux-arm64/Release/libSkiaSharp.so". Access to the path '/bin/linux-arm64' is denied. [/build/source/UI/UI.csproj]
       >     1 Warning(s)
       >     43 Error(s)
       >
       > Time Elapsed 00:00:39.23
```
