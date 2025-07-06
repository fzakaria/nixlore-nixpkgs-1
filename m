From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.2.0 -> 1.8.0
Date: Sun, 06 Jul 2025 11:13:26 +0000
Message-ID: <419533.c3041326355@nixpkgs.nixlore.dev>
In-Reply-To: <419533@nixpkgs.nixlore.dev>
References: <419533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419533#issuecomment-3041326355
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 1.6.2. The highlight of this update is the new commands in `$out/bin`. I've also taken the opportunity to move the Pangolin scripts and static files to `$out/share/pangolin` so we can have some semblance of FHS paths instead of the mess NextJS forces unto us.
