From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice: can not convert to pdf
Date: Sun, 09 Jun 2024 07:08:18 +0000
Message-ID: <318452.c2156358888@nixpkgs.nixlore.dev>
In-Reply-To: <318452@nixpkgs.nixlore.dev>
References: <318452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318452#issuecomment-2156358888
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to run `wpspdf` with `export QT_DEBUG_PLUGINS=1`, here is the log: https://pastebin.mozilla.org/VCTNSYa5. 
Seems like there is nothing to do about `libtiff.so`, maybe something else is broken in otherwise.
