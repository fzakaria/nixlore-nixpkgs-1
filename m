From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Invisible window on GNOME Wayland
Date: Sun, 11 May 2025 11:22:14 +0000
Message-ID: <404160.c2869774377@nixpkgs.nixlore.dev>
In-Reply-To: <404160@nixpkgs.nixlore.dev>
References: <404160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404160#issuecomment-2869774377
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this have any relationship with the fact [I'm now compiling a new and updated NVIDIA driver](https://gitlab.com/moduon/islands/-/commit/4133eddf8bec441d731bcd8a38f22b9245a5f617) to workaround [#396716](https://github.com/NixOS/nixpkgs/issues/396716)?

I don't think so since even cursor users (@sarahec) are having this issue.

Most likely a VSCode or Electron source bug. 

CC https://github.com/NixOS/nixpkgs/issues/382612 potentially?
