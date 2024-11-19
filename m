From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run an empty Avalonia .NET app from source using `dotnet run`
Date: Tue, 19 Nov 2024 03:33:43 +0000
Message-ID: <350147.c2484636313@nixpkgs.nixlore.dev>
In-Reply-To: <350147@nixpkgs.nixlore.dev>
References: <350147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350147#issuecomment-2484636313
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AlienJust is there something I could do to make it work out of the box? I mean contribute to Nix.

I mean it is interesting that there's Avalonia package, but it is also very surprising that installing it does not resolve the issue. I think the best solution would be to do something so that the `libSkiaSharp.so` that NuGet package brings somehow would be able to resolve installed libfontconfig without user doing anything.

P.S. not using flakes yet
