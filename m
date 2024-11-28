From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aegisub: 3.3.3 -> 3.4.0
Date: Thu, 28 Nov 2024 08:32:46 +0000
Message-ID: <359027.c2505534112@nixpkgs.nixlore.dev>
In-Reply-To: <359027@nixpkgs.nixlore.dev>
References: <359027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359027#issuecomment-2505534112
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/wangqr/Aegisub/commit/3556c9629ea6adc27a382ab507d5d076131919d2 would help fix aegisub on darwin.

(Also, I think I've mentioned this before, but `wxGTK32` is a misnomer on Darwin, as it doesn't depend on GTK at all. Renaming it to `wxwidgets_3_2` would probably be a good idea...)
