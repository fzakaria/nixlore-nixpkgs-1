From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add librist
Date: Mon, 11 Nov 2024 17:01:12 +0000
Message-ID: <353473.c2468642936@nixpkgs.nixlore.dev>
In-Reply-To: <353473@nixpkgs.nixlore.dev>
References: <353473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353473#issuecomment-2468642936
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

librist doesn't build for musl, which means this regressed building ffmpeg for musl. Fix is https://github.com/NixOS/nixpkgs/pull/355235.
