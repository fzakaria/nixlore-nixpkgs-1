From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Fri, 19 Apr 2024 04:06:27 +0000
Message-ID: <304349.c2065713355@nixpkgs.nixlore.dev>
In-Reply-To: <304349@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#issuecomment-2065713355
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres The darwin patch shouldn't be needed anymore. This also means the package requires `darwin.codesign` instead of `rcodesign` again.

Edit: It doesn't build on darwin, it looks like this update [might require a more recent apple SDK](https://www.github.com/mpv-player/mpv/issues/13763). (`error: value of type 'NSCondition' has no member 'withLock'`)
