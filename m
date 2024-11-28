From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aegisub: 3.3.3 -> 3.4.0
Date: Thu, 28 Nov 2024 01:15:53 +0000
Message-ID: <359027.c2505082155@nixpkgs.nixlore.dev>
In-Reply-To: <359027@nixpkgs.nixlore.dev>
References: <359027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359027#issuecomment-2505082155
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly they compile code specific to the wxWidgets Cocoa backend on macOS so even after @wegank’s work to get VapourSynth working on Darwin this still won’t go. Would be nice to get that backend packaged at some point.
