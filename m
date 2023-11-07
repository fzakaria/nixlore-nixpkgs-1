From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gmic: No display available.
Date: Tue, 07 Nov 2023 19:28:14 +0000
Message-ID: <265966.c1799754069@nixpkgs.nixlore.dev>
In-Reply-To: <265966@nixpkgs.nixlore.dev>
References: <265966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265966#issuecomment-1799754069
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just have to add `xorg.libX11` to `buildInputs` for this to start working, judging by what I'm seeing in the upstream `FindCImg.cmake` for gmic

I'm also like 99% sure it's also already in the runtime closure of even the `lib` output for gmic, so that shouldn't increase the closure size either

Would you be able to test adding `xorg.libX11` to `buildInputs` and make a PR?

Thank you!
