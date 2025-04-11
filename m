From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/television: init module
Date: Fri, 11 Apr 2025 11:16:23 +0000
Message-ID: <397872.c2796610574@nixpkgs.nixlore.dev>
In-Reply-To: <397872@nixpkgs.nixlore.dev>
References: <397872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397872#issuecomment-2796610574
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for the PR =)

Shell completions for `television` are not about expanding parameters: https://github.com/alexpasmantier/television/wiki/Shell-Autocompletion.

You can test it with bash by sourcing the file `source share/bash-completion/completions/tv.bash` and hitting Ctrl-R.

I think this should be an option of each shell's nix module. :thinking:
