From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.qtdeclarative: qmllint & qmllsp do not find the QML module
Date: Tue, 27 Aug 2024 02:33:33 +0000
Message-ID: <337502.c2311452136@nixpkgs.nixlore.dev>
In-Reply-To: <337502@nixpkgs.nixlore.dev>
References: <337502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337502#issuecomment-2311452136
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> QML search path is currently only constructed as part of `pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh`. We should prompt it to be part of `qtdeclarative` setup hook.

What does it entail and would it be possible for it to automatically pick up on other modules (Quickshell) ?
