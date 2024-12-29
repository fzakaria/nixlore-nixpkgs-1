From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oven-media-engine
Date: Sun, 29 Dec 2024 12:35:40 +0000
Message-ID: <368978.c2564711294@nixpkgs.nixlore.dev>
In-Reply-To: <368978@nixpkgs.nixlore.dev>
References: <368978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368978#issuecomment-2564711294
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the patch set should still work with FFmpeg 6, which is far preferable than pinning FFmpeg 4 which we have almost gotten rid of in the tree. Unfortunately the upstream PR has somewhat stalled: https://github.com/AirenSoft/OvenMediaEngine/pull/1626. Ideally it’d get patched for 7.1 too but I don’t really have the time or interest to do that myself at present.
