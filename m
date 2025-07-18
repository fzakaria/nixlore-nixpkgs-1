From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps to be built from source
Date: Fri, 18 Jul 2025 23:57:13 +0000
Message-ID: <296939.c3091277485@nixpkgs.nixlore.dev>
In-Reply-To: <296939@nixpkgs.nixlore.dev>
References: <296939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296939#issuecomment-3091277485
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[cypress](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cy/cypress/package.nix) most definitely uses Electron, but has tight integration with CDP that needs to be tested if the shell is changed.

I am surprised nobody has already mentioned [slack](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sl/slack/package.nix) desktop client? (Not sure if Slack officially supports Linux/arm64 now, but I tested it a while back, and it kinda worked. I couldn't join calls though)

and while already mentioned here, [uhk-agent](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/uh/uhk-agent/package.nix) has USB firmware updating capabilities, probably this is something that should be tested

*EDIT*: I thought of some more:
[vscode](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscode.nix)
[vscodium](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscodium.nix)
[windsurf](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/wi/windsurf/package.nix)
[code-cursor](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/code-cursor/package.nix)
[spotify](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sp/spotify/package.nix) (WIDEVINE)
