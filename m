From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gollum: make preStart conditional
Date: Sun, 29 Mar 2026 19:24:05 +0000
Message-ID: <374981.c4150917378@nixpkgs.nixlore.dev>
In-Reply-To: <374981@nixpkgs.nixlore.dev>
References: <374981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374981#issuecomment-4150917378
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the previously added `init` option and added instead a runtime `preStart`check now to check if `stateDir`is a bare repository. I am a bit afraid of the shell script, as I know how dodgy those can sometimes be. Hopefully robust enough.
