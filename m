From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: Icon does not display correctly in KDE taskbar/menu
Date: Thu, 22 May 2025 22:22:23 +0000
Message-ID: <409406.c2902736828@nixpkgs.nixlore.dev>
In-Reply-To: <409406@nixpkgs.nixlore.dev>
References: <409406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409406#issuecomment-2902736828
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should add something to `extraInstallCommands` that checks for and removes these files that may have been left from previous installs.
