From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard issues since upgrading to 23.11
Date: Tue, 05 Dec 2023 17:13:13 +0000
Message-ID: <271866.c1841257415@nixpkgs.nixlore.dev>
In-Reply-To: <271866@nixpkgs.nixlore.dev>
References: <271866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271866#issuecomment-1841257415
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm weird.

changing it to "x.xkb.x" does not seem to change anything.

I also do not see any kind of warning using it the old way.

My custom keyboard layout is also broken in a very weird way:
Basically the added modifier key (<) doesn't work, and a lot of the keys no longer have any upper-case; instead it will always type the lower case.

For the other issue of the console keymaps `console.keyMap = "de"` being broken (it is missing "öäü" and instead printing the "[ ]..."), should I open a separate issue?
