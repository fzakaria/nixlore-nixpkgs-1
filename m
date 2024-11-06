From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: _decimal extension module gets removed on darwin
Date: Wed, 06 Nov 2024 21:28:21 +0000
Message-ID: <354088.c2460819693@nixpkgs.nixlore.dev>
In-Reply-To: <354088@nixpkgs.nixlore.dev>
References: <354088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354088#issuecomment-2460819693
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't provide tkinter in the normal python package, since it is very large. It is instead available as `python3Packages.tkinter`, but we obviously cannot use that during the interpreter build.
