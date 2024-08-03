From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sat, 03 Aug 2024 17:33:36 +0000
Message-ID: <331491.c2267081310@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#issuecomment-2267081310
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see the comment you are pointing and is your correction ok as it doesn't pass nixfmt ?

Welp, I did not check it with `nixfmt`, sorry!

The first comment was about replacing `stdenv` with `stdenvNoCC` since we do not need the C compiler.
