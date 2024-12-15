From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv can not be opened on x86_64-darwin
Date: Sun, 15 Dec 2024 08:42:05 +0000
Message-ID: <356860.c2543560248@nixpkgs.nixlore.dev>
In-Reply-To: <356860@nixpkgs.nixlore.dev>
References: <356860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356860#issuecomment-2543560248
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need a treewide fix replacing `makeWrapper` with `makeBinaryWrapper` in the affected apps @NixOS/darwin-maintainers
