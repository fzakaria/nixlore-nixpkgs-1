From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: use drv version for aribcaption configureFlags logic
Date: Sat, 13 Jan 2024 19:02:55 +0000
Message-ID: <280784.c1890719371@nixpkgs.nixlore.dev>
In-Reply-To: <280784@nixpkgs.nixlore.dev>
References: <280784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280784#issuecomment-1890719371
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now this only affects jellyfin-ffmpeg where the aribcaption flag makes it break and that package is not needed on Darwin. We need a better pattern for the version anyways that does not have this issue to begin with.
