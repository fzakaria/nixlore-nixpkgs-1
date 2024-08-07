From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `digikam` won't start with `QT_QPA_PLATFORM=wayland` anymore
Date: Wed, 07 Aug 2024 12:01:15 +0000
Message-ID: <332981.c2273304325@nixpkgs.nixlore.dev>
In-Reply-To: <332981@nixpkgs.nixlore.dev>
References: <332981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332981#issuecomment-2273304325
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone back through the commits, building Digikam each time, and the last working commit seems to be https://github.com/NixOS/nixpkgs/commit/282f3440bb8965669df136c05291fcf90b7915c2, before the transition to 8.4.0 and qt6.
