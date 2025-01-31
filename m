From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] av1an: 0.4.3 -> 0.4.4
Date: Fri, 31 Jan 2025 16:00:41 +0000
Message-ID: <370509.c2627688432@nixpkgs.nixlore.dev>
In-Reply-To: <370509@nixpkgs.nixlore.dev>
References: <370509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370509#issuecomment-2627688432
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this is https://github.com/shssoichiro/ffmpeg-the-third/issues/63. Upstream bumped this dependency to a version with the fix in https://github.com/master-of-zen/Av1an/pull/912, so I guess I'll use that as a patch

x86_64-darwin was previously failing in 0.4.3
