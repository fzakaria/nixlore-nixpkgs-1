From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: restructure in preparation for fixed-point argument support and `overridePythonAttrs` deprecation
Date: Sun, 02 Feb 2025 21:09:50 +0000
Message-ID: <375921.c2629556383@nixpkgs.nixlore.dev>
In-Reply-To: <375921@nixpkgs.nixlore.dev>
References: <375921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375921#issuecomment-2629556383
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Merging this first and rebasing #376419 doesn't add extra friction when merging into staging. The only drawback is that #376419 would be unable to backport automatically.

I'll merge this one first to push dependent changes forward.
