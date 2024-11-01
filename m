From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: adb debugging in the browser is broken
Date: Fri, 01 Nov 2024 12:34:22 +0000
Message-ID: <352417.c2451802736@nixpkgs.nixlore.dev>
In-Reply-To: <352417@nixpkgs.nixlore.dev>
References: <352417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352417#issuecomment-2451802736
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could install `adb` into your global system path and then place a symlink to that in your profile I guess. Really though, firefox' ADB support should use the system ADB or provide a portable executable (i.e. statically linked).

I didn't even know Firefox had ADB support. What would you do with it?
