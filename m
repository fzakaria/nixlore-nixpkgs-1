From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer-bin: 2025.118.3 -> 2025.221.0
Date: Thu, 20 Feb 2025 16:21:54 +0000
Message-ID: <383602.r2630465154@nixpkgs.nixlore.dev>
In-Reply-To: <383602@nixpkgs.nixlore.dev>
References: <383602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383602#pullrequestreview-2630465154
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cursor is broken unless `OSU_SDL3=0` is set. See https://osu.ppy.sh/comments/3505287
