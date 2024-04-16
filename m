From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PPSSPP - Consider not using system ffmpeg (USE_SYSTEM_FFMPEG = false)
Date: Tue, 16 Apr 2024 20:07:45 +0000
Message-ID: <304616.c2059842256@nixpkgs.nixlore.dev>
In-Reply-To: <304616@nixpkgs.nixlore.dev>
References: <304616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304616#issuecomment-2059842256
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default we prefer to use system libraries, in order to avoid duplication and increase "cache hits" from Hydra.

Further, I particularly subscribe to some recommendations from Gentoo team:

https://blogs.gentoo.org/mgorny/2021/02/19/the-modern-packagers-security-nightmare/

https://wiki.gentoo.org/wiki/Why_not_bundle_dependencies

Nonetheless I will verify this issue tomorrow or asap
