From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Wed, 27 Aug 2025 20:56:55 +0000
Message-ID: <404663.c3229720124@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3229720124
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also use zsh so that could have something to do with it, but I do know that the `/bin/bash` shebang is hard coded in the shell script. I think `wrapProgram` in my derivation is supposed to deal with this, as the derivation output worked for me, while i got a similar error when I just ran the script.

Should be a pretty simple fix though. I'll try adding the correct shebang and see if the shell has anything to do with it.
