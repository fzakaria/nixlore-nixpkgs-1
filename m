From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Mon, 05 May 2025 15:07:38 +0000
Message-ID: <398984.c2851313105@nixpkgs.nixlore.dev>
In-Reply-To: <398984@nixpkgs.nixlore.dev>
References: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984#issuecomment-2851313105
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it seems that adding the fixes the .NET binary build does to the self-contained binaries makes `vsdbg` work again:

![Image](https://github.com/user-attachments/assets/cebb5b05-dd08-437a-8df6-ab8298312bb2)

I'll be making a PR to adjust this now.
