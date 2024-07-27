From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewideish: make use of lib.cmakeBool and lib.cmakeFeature
Date: Sat, 27 Jul 2024 13:17:45 +0000
Message-ID: <330278.c2254147690@nixpkgs.nixlore.dev>
In-Reply-To: <330278@nixpkgs.nixlore.dev>
References: <330278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330278#issuecomment-2254147690
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chatting with @dwt the `head -100` is probably better replaced by `sed -n 0,100p` and for the next chunk `sed -n 101,200p` and so on.
