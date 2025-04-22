From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtsvg. Qt introduced by sdl3 dependency.
Date: Tue, 22 Apr 2025 09:21:58 +0000
Message-ID: <400479.c2820710635@nixpkgs.nixlore.dev>
In-Reply-To: <400479@nixpkgs.nixlore.dev>
References: <400479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400479#issuecomment-2820710635
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this has only been introduced in the last week

That's surprising! Do you have a Nixpkgs revision where it worked? I'm not aware of it having ever been fixed since the original issue. Perhaps some package didn't depend on Qt before, and now does?
