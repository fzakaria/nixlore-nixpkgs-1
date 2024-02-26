From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mattermost_8.1.10_=E2=86=92_9.5.1?=
Date: Mon, 26 Feb 2024 00:57:52 +0000
Message-ID: <291409.c1963142077@nixpkgs.nixlore.dev>
In-Reply-To: <291409@nixpkgs.nixlore.dev>
References: <291409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291409#issuecomment-1963142077
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @stuebinm, when I added `mmctl` to nixpkgs, [it was in its own repo](https://github.com/NixOS/nixpkgs/pull/151779/files#diff-20ccc82410b9c2553358d9496641280375eaca2cf61149dc939f1362f27086a8R7-R8), so it's a historical reason. however, I see a disk space benefit in keeping it separated: `mmctl` is genereally used on the admin's desktop, not on the instance server, so the `mattermost` binary would be useless there. what do you think?
