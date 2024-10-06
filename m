From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_7: 7.0.2 -> 7.1; xeve: 0.5.0 -> 0.5.1
Date: Sun, 06 Oct 2024 00:34:21 +0000
Message-ID: <346552.c2395240748@nixpkgs.nixlore.dev>
In-Reply-To: <346552@nixpkgs.nixlore.dev>
References: <346552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346552#issuecomment-2395240748
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu @jopejoe1 Any objections to just merging this? It looks like, in classic FFmpeg fashion, [they’ve broken at least one API](https://github.com/AirenSoft/OvenMediaEngine/pull/1626#issuecomment-2395079229), but I expect it to be less bad than 6 → 7 which has gone smoothly so far, and it’d be nice to ship 24.11 on the latest release.
