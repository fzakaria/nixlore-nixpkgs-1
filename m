From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix Xf86videointel driver immediate crash on NixOS (Mesa Patch Backport)
Date: Sat, 22 Feb 2025 19:31:21 +0000
Message-ID: <378393.c2676363824@nixpkgs.nixlore.dev>
In-Reply-To: <378393@nixpkgs.nixlore.dev>
References: <378393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378393#issuecomment-2676363824
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the release notes: we should probably not change them retroactively, but if we backport the fix then they become incorrect... What's certainly safe to do is to mention that the driver is fixed in the upcoming 25.05.
