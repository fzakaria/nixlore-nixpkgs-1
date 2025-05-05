From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Invisible window on GNOME Wayland
Date: Mon, 05 May 2025 19:33:57 +0000
Message-ID: <404160.c2852125824@nixpkgs.nixlore.dev>
In-Reply-To: <404160@nixpkgs.nixlore.dev>
References: <404160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404160#issuecomment-2852125824
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem is happening to `code-cursor` which is a fork of vscode. Try running it with `--ozone-platform=x11`.

I'm obscurely glad that the problem is happening in vscode proper. (I can reproduce it on KDE by the way).
