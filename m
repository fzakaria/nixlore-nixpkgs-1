From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: Transparent window
Date: Thu, 05 Jun 2025 08:25:49 +0000
Message-ID: <414012.c2943229036@nixpkgs.nixlore.dev>
In-Reply-To: <414012@nixpkgs.nixlore.dev>
References: <414012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414012#issuecomment-2943229036
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run 
```
unset NIXOS_OZONE_WL
code
```
It works, but if I launch from `code.desktop`. I got the transparent window. I don't have an environment variable set. :/
