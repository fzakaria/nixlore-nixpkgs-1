From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: february 2025 releases
Date: Wed, 12 Feb 2025 17:55:11 +0000
Message-ID: <381484.c2654459000@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484#issuecomment-2654459000
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clr-loader failure:

```
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       >   Determining projects to restore...
       > /nix/store/slzxg922wnvw08i1nvhxx5v507gx5w5a-dotnet-sdk-8.0.406/share/dotnet/sdk/8.0.406/NuGet.targets(174,5): error : '0.2.7.post0' is not a valid version string. (Parameter 'value') [/build/clr_loader-0.2.7.post0/netfx_loader/ClrLoader.csproj]
```
