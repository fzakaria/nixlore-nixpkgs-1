From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codd: init at 0.1.6
Date: Sun, 12 Jan 2025 19:53:05 +0000
Message-ID: <338660.c2585895166@nixpkgs.nixlore.dev>
In-Reply-To: <338660@nixpkgs.nixlore.dev>
References: <338660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338660#issuecomment-2585895166
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I'm terribly sorry. I only recently fixed those tests for MacOS and I forgot about that!
I just force-pushed a bump to codd 0.1.6, which _should_ have those tests fixed for MacOS, as they now run in codd's CI with MacOS too.
