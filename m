From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable debug info
Date: Fri, 08 Dec 2023 16:26:11 +0000
Message-ID: <272009.c1847479801@nixpkgs.nixlore.dev>
In-Reply-To: <272009@nixpkgs.nixlore.dev>
References: <272009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272009#issuecomment-1847479801
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't say we couldn't, but writing that code takes more time, while the revert is quick.

I pushed a revert at https://github.com/NixOS/nixpkgs/pull/272947, happy to review another commit that introduces debuginfo for known-working platforms afterwards, but no need to keep staging broken until someone does do that.
