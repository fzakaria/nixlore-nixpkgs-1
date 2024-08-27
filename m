From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] ffmpeg_4: almost drop
Date: Tue, 27 Aug 2024 06:10:20 +0000
Message-ID: <336401.c2311652013@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401#issuecomment-2311652013
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, we could actually drop `ffmpeg_4-full` already. That would save Hydra some build cycles and allow some of the conditionals in the FFmpeg package to be dropped. Not sure if it’s worth it over just waiting for Spotify and REAPER to update though. (Whenever that happens…)
