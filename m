From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] ntp: fix build with gcc-14
Date: Mon, 23 Dec 2024 12:04:54 +0000
Message-ID: <366685.c2559573543@nixpkgs.nixlore.dev>
In-Reply-To: <366685@nixpkgs.nixlore.dev>
References: <366685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366685#issuecomment-2559573543
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream bug https://bugs.ntp.org/show_bug.cgi?id=3926 but the fix doesn't appear in the repo yet. I think I should've used a `--replace-warn` rather than `--replace-fail` to not break the auto-update process.
