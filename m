From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] advance-touch: init at 1.0.2
Date: Sat, 21 Jun 2025 16:21:18 +0000
Message-ID: <418493.c2993658151@nixpkgs.nixlore.dev>
In-Reply-To: <418493@nixpkgs.nixlore.dev>
References: <418493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418493#issuecomment-2993658151
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think it is worth packaging. Last real commit was from 2018 (https://github.com/tanrax/terminal-AdvancedNewFile/commit/a6306bcb0ab4d4024d336ae803f9713499e098e4). And does anyone know `install`? It's provided by coreutils, has the functionality to create multiple directories at the same time (`install -d foo/bar baz`), has the functionality to create an empty file inside a directory tree (`install -D /dev/null ./foo/bar/baz`).
