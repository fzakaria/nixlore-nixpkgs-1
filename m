From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mkvtoolnix
Date: Thu, 17 Oct 2024 14:34:48 +0000
Message-ID: <348851.c2419727652@nixpkgs.nixlore.dev>
In-Reply-To: <348851@nixpkgs.nixlore.dev>
References: <348851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348851#issuecomment-2419727652
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `media_player.cpp` is using qDebug() without including it

That’s the thing though: it *does* `#include <QDebug>`, but adding that to `media_player.h` as well does fix.
