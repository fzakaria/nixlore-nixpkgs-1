From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `zulu8` with JavaFX
Date: Fri, 08 Mar 2024 07:58:57 +0000
Message-ID: <294234.c1985218643@nixpkgs.nixlore.dev>
In-Reply-To: <294234@nixpkgs.nixlore.dev>
References: <294234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294234#issuecomment-1985218643
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember encountering this during a last bump, but eventually abandoned it because something like `libavcodec.so.53` point to obsolete versions of ffmpeg that no longer exist in Nixpkgs. I'll probably mark `zulu` with `enableJavaFX = true` on Linux as broken at some time this week.
