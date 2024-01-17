From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5, qt6: use versioned QML import paths in wrappers
Date: Wed, 17 Jan 2024 15:28:57 +0000
Message-ID: <281486.c1896049357@nixpkgs.nixlore.dev>
In-Reply-To: <281486@nixpkgs.nixlore.dev>
References: <281486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281486#issuecomment-1896049357
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are already using versioned `qtQmlPrefix`, can we make use of that, e.g. filtering the paths in `QML2_IMPORT_PATH` by suffix  (or sorting? So the correct ones are always prioritized).
