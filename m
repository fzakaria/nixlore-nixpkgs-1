From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winetricks: not working on WoW64 wine build, detection mechanism fails due to wrapper scripts
Date: Fri, 09 Oct 2026 15:54:42 +0000
Message-ID: <338367.c6084406702@nixpkgs.nixlore.dev>
In-Reply-To: <338367@nixpkgs.nixlore.dev>
References: <338367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338367#issuecomment-6084406702
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be an option to make wine use `makeBinaryWrapper` instead of `makeWrapper`?
