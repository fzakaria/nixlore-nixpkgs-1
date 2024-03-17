From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.9.0.0 -> 4.10.0.0
Date: Sun, 17 Mar 2024 00:45:32 +0000
Message-ID: <266365.c2002210895@nixpkgs.nixlore.dev>
In-Reply-To: <266365@nixpkgs.nixlore.dev>
References: <266365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266365#issuecomment-2002210895
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.12.2.0 crashes for me on startup too. reported to https://github.com/meganz/MEGAsync/issues/915 (with no debug symbols).

 4.10.0.0 starts, I was able to log in, but it's stuck at fetching the files' list. I didn't see any crashdump.
