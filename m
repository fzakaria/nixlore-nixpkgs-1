From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Wed, 06 Aug 2025 02:30:47 +0000
Message-ID: <420035.c3157207129@nixpkgs.nixlore.dev>
In-Reply-To: <420035@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#issuecomment-3157207129
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

great!
I I tried looking for how to reproduce the `dotnet run --project src/PixiEditor.Desktop/PixiEditor.Desktop.csproj -r linux-x64` command as close as possible, and looked through all the options in https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md, it isn't even listed as an option :cry:.

Also
```nix
  projectFile = "src/PixiEditor.Desktop/PixiEditor.Desktop.csproj";
```
seems to be enough then!
