From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_testing.broadcom-sta
Date: Sat, 19 Apr 2025 06:44:01 +0000
Message-ID: <392949.c2816573679@nixpkgs.nixlore.dev>
In-Reply-To: <392949@nixpkgs.nixlore.dev>
References: <392949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392949#issuecomment-2816573679
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it's broken again in 6.15 due to `typedefs.h`.
