From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aegisub: 3.3.3 -> 3.4.0
Date: Thu, 28 Nov 2024 08:35:27 +0000
Message-ID: <359027.c2505538946@nixpkgs.nixlore.dev>
In-Reply-To: <359027@nixpkgs.nixlore.dev>
References: <359027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359027#issuecomment-2505538946
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think [wangqr/Aegisub@3556c96](https://github.com/wangqr/Aegisub/commit/3556c9629ea6adc27a382ab507d5d076131919d2) would help fix aegisub on darwin.

Aha, a regression, interesting! I guess I should port that to the active fork then :)

> (Also, I think I've mentioned this before, but `wxGTK32` is a misnomer on Darwin, as it doesn't depend on GTK at all. Renaming it to `wxwidgets_3_2` would probably be a good idea...)

Oh, I had no idea and just assumed. That is indeed extremely confusing.
