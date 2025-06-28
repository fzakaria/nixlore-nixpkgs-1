From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: fix mod playback
Date: Sat, 28 Jun 2025 14:07:46 +0000
Message-ID: <387838.r2968574238@nixpkgs.nixlore.dev>
In-Reply-To: <387838@nixpkgs.nixlore.dev>
References: <387838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387838#pullrequestreview-2968574238
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`libxmp` was already added in #402066, but I didn't know that it replaces `libmodplug`. You can fix the eval by modifying the PR to just drop the latter.
