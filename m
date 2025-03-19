From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Wed, 19 Mar 2025 15:40:55 +0000
Message-ID: <385497.c2737120730@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-2737120730
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, yeah. I bumped kmscon's version and it seems to hog the GPU all by itself. It's unfortunate and in hindsight I should've probably tested for that.

In the meantime, I'll file an issue. If it comes to it, I'll revert the version bump.
