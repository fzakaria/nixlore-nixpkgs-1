From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run an empty Avalonia .NET app from source using `dotnet run`
Date: Tue, 05 Aug 2025 00:03:53 +0000
Message-ID: <350147.c3152842420@nixpkgs.nixlore.dev>
In-Reply-To: <350147@nixpkgs.nixlore.dev>
References: <350147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350147#issuecomment-3152842420
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be more interested in knowing if it's possible to make an FHS package same way we have `vscode-fhs` and the likes.

So far, being new to Nix, I feel like getting standard Rust and dotnet tooling to work in a 'comfortable' way for more than just the basic use case is unnecessarily more difficult than it should be. Between gaps in documentation and lack of easy options. (Way way more for .NET than for Rust)

Other parts of the system, be it even configuring dual GPU felt considerably easier.
I wouldn't mind trying to give it a shot.

Edit: Had a stab at it myself:

https://github.com/user-attachments/assets/e8adb38e-d1e6-462e-a667-09fbf54bb489

Here's `nexusmods-app` built directly from source, using `jetbrains.rider-fhs` package I'll PR soon.
(Depends on Avalonia, and some other libraries with native libs under the hood)
