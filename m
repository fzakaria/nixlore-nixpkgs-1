From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debugpy halts any build at the check phase
Date: Fri, 19 Jan 2024 20:27:33 +0000
Message-ID: <262000.c1901066648@nixpkgs.nixlore.dev>
In-Reply-To: <262000@nixpkgs.nixlore.dev>
References: <262000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262000#issuecomment-1901066648
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kira-bruneau Are you able to reproduce an infinite hang during `pytestCheckPhase`:
```
nix build --print-build-logs --option substitute false 'nixpkgs#python310Packages.debugpy'
```
