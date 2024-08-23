From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 12:57:06 +0000
Message-ID: <323355.c2307040703@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2307040703
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hwspeedy: Nice progress!

> How do I add QT5 build requirements to nix file: libqt5opengl5-dev qtbase5-dev, that are needed for next stable/master repo (rev="refs/heads/master")?

grepping nixpkgs? I couldn't find libqt5opengl5-dev equivalent, but I think qtbase5-dev is made available by adding `qt5.qtbase` to buildInputs. Or if you want the exact dev output: `lib.getDev qt5.qtbase`.
