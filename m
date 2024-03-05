From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: Enable ffmpeg support in tools when ffmpegSupport is enabled
Date: Tue, 05 Mar 2024 18:55:42 +0000
Message-ID: <293549.c1979438125@nixpkgs.nixlore.dev>
In-Reply-To: <293549@nixpkgs.nixlore.dev>
References: <293549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293549#issuecomment-1979438125
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC ffmpeg support was disabled by default in the first place because it was creating a dependency loop (I think via SDL). This could probably be worked around by putting tools in a separate output? Or by explicitly depending on the lib output in other derivations.

Found it: #288911
