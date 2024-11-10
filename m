From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 08:47:34 +0000
Message-ID: <354936.c2466644171@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466644171
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently looking into which of these we can enable in regular ffmpeg without too much of an increase in closure size. But some of the things are surprisingly heavy such as `openmpt` which adds ~60MiB.

I'll definitely enable all of these for jellyfin-ffmpeg.
