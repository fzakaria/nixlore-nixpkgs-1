From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: compile with harfbuzz
Date: Sun, 04 Feb 2024 12:25:09 +0000
Message-ID: <283527.r1861415019@nixpkgs.nixlore.dev>
In-Reply-To: <283527@nixpkgs.nixlore.dev>
References: <283527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283527#pullrequestreview-1861415019
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

harfbuzz support was only added in 6.1, this currently fails building ffmpeg 4, 5 and jellyfin.

also needs a rebase
