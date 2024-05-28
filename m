From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add "/run/opengl-driver" to jellyfin runtimeDeps
Date: Tue, 28 May 2024 22:18:13 +0000
Message-ID: <315415.c2136195346@nixpkgs.nixlore.dev>
In-Reply-To: <315415@nixpkgs.nixlore.dev>
References: <315415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315415#issuecomment-2136195346
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm annoyed that this override was necessary.

Makes sense!

> Intel Media SDK can act as a proxy that dispatches to onevpl-intel-gpu.

The intel-media-sdk mentions security issues that makes me think it would be preferable to set ffmpeg to use oneVPL via a flag?
