From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Sat, 03 Aug 2024 10:10:59 +0000
Message-ID: <331795.c2266663200@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2266663200
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it was bad enough how much FFmpeg breaks ABI compatibility, but now you’re telling me they have stringly‐typed APIs that break compatibility without any compile‐time indication?!

Pushed the patch. ~~I notice that Arch doesn’t include the other FFmpeg 5 fix we have…~~ (edit: they do, they just source it directly from GitHub)
