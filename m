From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Mon, 06 Nov 2023 00:21:54 +0000
Message-ID: <264965.c1793899583@nixpkgs.nixlore.dev>
In-Reply-To: <264965@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#issuecomment-1793899583
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You sneaked controversial changes (the qutebrowser stuff) in

I think you are confused here.

It was in fact *you* who sneaked controversial changes to qutebrowser in https://github.com/NixOS/nixpkgs/pull/250171 which deleted `qt5.qutebrowser` (the only one that builds under many configurations) into a version-bump PR titled "qutebrowser: 2.5.4 -> 3.0.0".
