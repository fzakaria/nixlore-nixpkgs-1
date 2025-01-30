From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal_1_15: init at 1.15.1
Date: Thu, 30 Jan 2025 20:44:33 +0000
Message-ID: <372897.c2625539458@nixpkgs.nixlore.dev>
In-Reply-To: <372897@nixpkgs.nixlore.dev>
References: <372897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372897#issuecomment-2625539458
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that AHK_X11 needs Crystal 1.11 anyway to work around a bug (which is present in the current version in nixpkgs). I opened #378118 for that. After it's merged, `ahk_x11` will be safe from this PR.
