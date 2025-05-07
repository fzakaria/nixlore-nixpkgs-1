From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: improve update script
Date: Wed, 07 May 2025 06:09:59 +0000
Message-ID: <404828.c2857175568@nixpkgs.nixlore.dev>
In-Reply-To: <404828@nixpkgs.nixlore.dev>
References: <404828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404828#issuecomment-2857175568
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaryn Oh, I see — I might have misunderstood that. I haven’t received the automatic update for `dbeaver-bin` for about a month, so I had to update it manually in #404824. I assumed the script was being run from the package directory and tried to fix it (along with two other similar scripts, this one and #404825). If it's actually run from the root of nixpkgs, then you're right — it's not really broken.

Either way, this change at least makes the script runnable from any directory now.
