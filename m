From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vscode: Disable symbol stripping for VSCode
Date: Fri, 04 Apr 2025 16:19:54 +0000
Message-ID: <392444.c2779218565@nixpkgs.nixlore.dev>
In-Reply-To: <392444@nixpkgs.nixlore.dev>
References: <392444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392444#issuecomment-2779218565
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, as I understand it, you have only experienced this on Insiders build and with the dotnet extension. 

Do you encounter the error when installing or when running/using the dotnet extension?

Could you check if it works with the release version of VSCode? 

And also try using the dotnet extension packaged on Nixpkgs (you can search the wiki on how to do that).

Lastly try these steps with the vscode-fhs if the solutions above do not help.
