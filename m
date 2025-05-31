From: "snrubthinks" <snrubthinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libplacebo: fails to compile shader on vulkan
Date: Sat, 31 May 2025 05:52:48 +0000
Message-ID: <412382.c2924409015@nixpkgs.nixlore.dev>
In-Reply-To: <412382@nixpkgs.nixlore.dev>
References: <412382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412382#issuecomment-2924409015
X-GitHub-Login: snrubthinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting commit 19b0dd56a138b62be1c406ad7031ce8852af40eb worked around the issue for me, so looks to be a regression caused by libplacebo 7.351.0
