From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 28 Mar 2025 17:38:02 +0000
Message-ID: <389585.c2762021145@nixpkgs.nixlore.dev>
In-Reply-To: <389585@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#issuecomment-2762021145
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The command I run is: `vscode-extensions-update --platforms vscode-extensions.visualjj.visualjj`
> > But it only update the `x86_64-linux` (my own local platform). Is there a way to update all the platforms available?
> 
> Sorry, I wrote the wrong condition for the `if` statement. Also, to use this, `nix` needs to be able to build for other platforms.

There's no sorry needed here :) Do you plan to do an update PR?

If yes, WDYT about using the method `execute_command` in place of `with subprocess.Popen(...)` ?
