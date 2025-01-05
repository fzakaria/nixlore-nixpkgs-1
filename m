From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging-next-24.11] Node.js backports
Date: Sun, 05 Jan 2025 17:08:00 +0000
Message-ID: <371149.c2571691310@nixpkgs.nixlore.dev>
In-Reply-To: <371149@nixpkgs.nixlore.dev>
References: <371149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371149#issuecomment-2571691310
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I foolishly only tested v20 to speed the process of unblocking `staging-next-24.11` up. Will check the other versions too and patch as appropriate.

(We could potentially just upgrade `libuv` next cycle on 24.11, I don’t know if it’s breaking or not?)
