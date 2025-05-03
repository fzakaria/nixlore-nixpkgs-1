From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Sat, 03 May 2025 22:07:10 +0000
Message-ID: <398984.c2848830431@nixpkgs.nixlore.dev>
In-Reply-To: <398984@nixpkgs.nixlore.dev>
References: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984#issuecomment-2848830431
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this might be because of the dotnet runtime, in the linked issue above.

@donottellmetonottellyou the issue is the same, however fixing the .NET runtime won't fix this here because it is a self-contained binary. The same solution will need to be applied here.

I assume what might've happened is that ICU was updated to an incompatible version or something similar.
