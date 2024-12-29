From: "ThiloBohr" <ThiloBohr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: activitywatch installation fails with "setuptools not installed" (since update to 24.11 I assume)
Date: Sun, 29 Dec 2024 21:30:50 +0000
Message-ID: <369053.c2564843342@nixpkgs.nixlore.dev>
In-Reply-To: <369053@nixpkgs.nixlore.dev>
References: <369053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369053#issuecomment-2564843342
X-GitHub-Login: ThiloBohr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated my system to current release-24.11 branch (which includes the merged commit from https://github.com/NixOS/nixpkgs/pull/368560) and can confirm that the commit fixed the build problem. Thanks @Marlinc, @LordGrimmauld and @misuzu !
