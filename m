From: "samchouse" <samchouse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vscode: Disable symbol stripping for VSCode
Date: Fri, 11 Apr 2025 13:44:06 +0000
Message-ID: <392444.c2796960519@nixpkgs.nixlore.dev>
In-Reply-To: <392444@nixpkgs.nixlore.dev>
References: <392444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392444#issuecomment-2796960519
X-GitHub-Login: samchouse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not an issue with the dotnet extension installed within VSCode, it's an issue with symbol stripping and the native code (written in dotnet) that verifies all extension signatures from what I understand.

I have the same issue on Insiders which I presume will come to Stable once it is merged in. All extensions throw this error and this prevents things like extensions autoupdating.
