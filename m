From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Thu, 29 Aug 2024 01:42:44 +0000
Message-ID: <337855.c2316555301@nixpkgs.nixlore.dev>
In-Reply-To: <337855@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#issuecomment-2316555301
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have successfully built `ffmpeg{,4,6}{,-headless,-full}` and `python{311,312}Packages.{av,ffmpeg-python}` on `aarch64-linux`, and am in the process of building them on the other major platforms.

Now built on `x86_64-linux` and `aarch64-darwin`, after a lot of tedious stdenv‐building. Doing `x86_64-darwin` now.
