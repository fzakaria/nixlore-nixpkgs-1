From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qmk on aarch64-darwin.
Date: Sat, 02 Dec 2023 23:58:45 +0000
Message-ID: <270986.c1837284333@nixpkgs.nixlore.dev>
In-Reply-To: <270986@nixpkgs.nixlore.dev>
References: <270986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270986#issuecomment-1837284333
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#271787 fixes the cross-compiler issues, but fixing the qmk build failure on aarch64-darwin will require updated the qmk derivation to use a newer version of GCC. It’s currently hard-coded to use GCC 8.
