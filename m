From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Sat, 26 Jul 2025 13:11:47 +0000
Message-ID: <409005.c3121805405@nixpkgs.nixlore.dev>
In-Reply-To: <409005@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#issuecomment-3121805405
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not seem right, that virtualbox with hardening should break, if it is patched in postPatch.

@FriedrichAltheide As I mentioned in my comment, I attempted to patch the libGL path in postPatch, but 3D acceleration still doesn't function when hardening is enabled. Looking at PR #313390, which fixed 3D acceleration issues, I noticed it didn't address hardening scenarios. Perhaps supporting 3D acceleration with hardening enabled wasn't meant to be a consideration in the first place.
