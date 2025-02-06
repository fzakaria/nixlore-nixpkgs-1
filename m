From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Thu, 06 Feb 2025 12:58:37 +0000
Message-ID: <378580.c2639760541@nixpkgs.nixlore.dev>
In-Reply-To: <378580@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#issuecomment-2639760541
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we still build any amazon images in hydra? We should disable them there.

Yes and currently the https://github.com/nixos/amis repo depends on that.  We can switch over now that Github Actions supports ARM though.  I just haven't found the time yet.
