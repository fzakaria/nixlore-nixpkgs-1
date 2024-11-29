From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ffmpeg-headless: uplift
Date: Fri, 29 Nov 2024 21:16:38 +0000
Message-ID: <354952.c2508670766@nixpkgs.nixlore.dev>
In-Reply-To: <354952@nixpkgs.nixlore.dev>
References: <354952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354952#issuecomment-2508670766
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke building ffmpeg for musl. Fix is https://github.com/NixOS/nixpkgs/pull/360234.
