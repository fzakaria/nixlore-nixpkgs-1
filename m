From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: 0.20.0 -> 0.22.3; voicevox-engine: 0.20.0 -> 0.22.2; voicevox-core: 0.15.4 -> 0.15.7
Date: Thu, 02 Jan 2025 21:14:28 +0000
Message-ID: <367083.c2568386202@nixpkgs.nixlore.dev>
In-Reply-To: <367083@nixpkgs.nixlore.dev>
References: <367083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367083#issuecomment-2568386202
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, my bad. I wasn't aware that `x86_64-darwin` was already in `tensorflow-bin.meta.badPlatforms` and is being skipped, even though you posted that earlier. I'm a bit confused about why I though this was an issue originally, but I guess that doesn't matter, now 😅
