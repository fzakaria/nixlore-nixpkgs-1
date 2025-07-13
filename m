From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: Add optional GUI and firmware components
Date: Sun, 13 Jul 2025 03:37:23 +0000
Message-ID: <424621.c3066506156@nixpkgs.nixlore.dev>
In-Reply-To: <424621@nixpkgs.nixlore.dev>
References: <424621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424621#issuecomment-3066506156
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking this over so quick! I agree that it makes sense to include everything by default. The full version takes up about 200MB whereas the minimal version from before took only a few MB. I would suggest we change the default of `desktopVideoFull` from `false` to `true` to preserve the option of a minimal install.
