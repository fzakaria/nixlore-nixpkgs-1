From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Sat, 03 May 2025 23:30:27 +0000
Message-ID: <398984.c2848857039@nixpkgs.nixlore.dev>
In-Reply-To: <398984@nixpkgs.nixlore.dev>
References: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984#issuecomment-2848857039
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> If the .NET from the SDK is broken, it should generate a warning, but not cause the binaries themselves to not run at all.

@GGG-KILLER 

It might be a "reasonable assumption" that the creators of the binary might make that either the user has a working sdk, or no sdk at all. If the binary has a bug or isn't specifically programmed to handle the case where the sdk exists but errors, then the binary would fail, right?
