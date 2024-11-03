From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add missing variant requirements for amf
Date: Sun, 03 Nov 2024 01:26:09 +0000
Message-ID: <353118.c2453251992@nixpkgs.nixlore.dev>
In-Reply-To: <353118@nixpkgs.nixlore.dev>
References: <353118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353118#issuecomment-2453251992
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah since the full variant has a lot of stuff that is of really questionable utility and security status I’d like for everything people could reasonably actually want to use to be in the other variants where possible. That way we wouldn’t run into things like MPEG’s dead‐on‐arrival codecs breaking the Handbrake build because it uses `-full`.
