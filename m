From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: use drv version for aribcaption configureFlags logic
Date: Sat, 13 Jan 2024 19:25:48 +0000
Message-ID: <280784.c1890746573@nixpkgs.nixlore.dev>
In-Reply-To: <280784@nixpkgs.nixlore.dev>
References: <280784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280784#issuecomment-1890746573
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now this only affects jellyfin-ffmpeg where the aribcaption flag makes it break and that package is not needed on Darwin. We need a better pattern for the version anyways that does not have this issue to begin with.

How so it's not needed? It is available on darwin.
