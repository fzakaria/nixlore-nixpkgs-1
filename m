From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyte: 0.8.1 -> 0.8.2
Date: Tue, 08 Oct 2024 22:55:41 +0000
Message-ID: <347321.c2400956557@nixpkgs.nixlore.dev>
In-Reply-To: <347321@nixpkgs.nixlore.dev>
References: <347321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347321#issuecomment-2400956557
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why you ran into trouble building xonsh, @itepastra. It seems to work for me:

Result of `nixpkgs-review pr 347321` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages built:

- python311Packages.bpython
- python311Packages.bpython.dist
- python311Packages.curtsies
- python311Packages.curtsies.dist
- python311Packages.lineedit
- python311Packages.lineedit.dist
- python311Packages.pyte
- python311Packages.pyte.dist
- python311Packages.radian
- python311Packages.radian.dist
- python311Packages.xonsh
- python311Packages.xonsh.dist
- python312Packages.bpython
- python312Packages.bpython.dist
- python312Packages.curtsies
- python312Packages.curtsies.dist
- python312Packages.lineedit
- python312Packages.lineedit.dist
- python312Packages.pyte
- python312Packages.pyte.dist
- python312Packages.radian
- python312Packages.radian.dist
- python312Packages.xonsh
- python312Packages.xonsh.dist
- termtosvg
- termtosvg.dist
- thefuck
- thefuck.dist
- vscode-extensions.reditorsupport.r
- xonsh
