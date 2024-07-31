From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {qt5,qt6}.qtwebengine: add patches for FFmpeg 7
Date: Wed, 31 Jul 2024 17:53:24 +0000
Message-ID: <330648.c2261054068@nixpkgs.nixlore.dev>
In-Reply-To: <330648@nixpkgs.nixlore.dev>
References: <330648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330648#issuecomment-2261054068
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Did you figure out if `qtwebengine` actually needs to be propagating all the libraries it currently does? The build‐time problems here were all related to that, and it’s basically the only thing that makes me nervous about doing an update like this.
