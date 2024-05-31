From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Replace testTarget with testTargets
Date: Fri, 31 May 2024 14:13:28 +0000
Message-ID: <306283.c2142305445@nixpkgs.nixlore.dev>
In-Reply-To: <306283@nixpkgs.nixlore.dev>
References: <306283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306283#issuecomment-2142305445
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to actually throw a warning if someone explicitly sets the old value?

This sounds good. I'll make it emit a warning (using `lib.warn`) if a user tries to use the old setting.
