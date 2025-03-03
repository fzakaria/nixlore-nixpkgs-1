From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: don't wrap inside libexec
Date: Mon, 03 Mar 2025 19:25:03 +0000
Message-ID: <386808.c2695340347@nixpkgs.nixlore.dev>
In-Reply-To: <386808@nixpkgs.nixlore.dev>
References: <386808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386808#issuecomment-2695340347
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll test out some more packages beforehand, but I think only very recent packages could have possibly been broken by the `app.isPackaged` issue. (The issue would have already come up once a source-built electron became the default.)
