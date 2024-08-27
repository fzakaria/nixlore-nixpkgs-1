From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.qtdeclarative: qmllint & qmllsp do not find the QML module
Date: Tue, 27 Aug 2024 03:29:47 +0000
Message-ID: <337502.c2311498342@nixpkgs.nixlore.dev>
In-Reply-To: <337502@nixpkgs.nixlore.dev>
References: <337502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337502#issuecomment-2311498342
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @K900 for comments. Also @Artturin who was trying to fix qt cross compilation.

Some further improvements upon this: qttools should be moved to `nativeBuildInputs`, and `QTTOOLSPATH` construction should be part of its setup hook.
