From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: fix build on darwin
Date: Tue, 01 Oct 2024 02:14:58 +0000
Message-ID: <345600.c2384645368@nixpkgs.nixlore.dev>
In-Reply-To: <345600@nixpkgs.nixlore.dev>
References: <345600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345600#issuecomment-2384645368
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gonic failing wasn't my fault, but why not fix it while we're at it (was failing b/c of Darwin sandbox). Hydrus tests also blow up in the sandbox; not a trivial fix, so I'm just leaving it for now.
