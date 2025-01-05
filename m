From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging-next-24.11] Node.js backports
Date: Sun, 05 Jan 2025 18:19:36 +0000
Message-ID: <371149.c2571710182@nixpkgs.nixlore.dev>
In-Reply-To: <371149@nixpkgs.nixlore.dev>
References: <371149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371149#issuecomment-2571710182
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those just look like regular ofborg transient failures and timeouts rather than anything too concerning. Sorry for missing that PR; it should be fine to throw the SQLite changes and `libuv` bump in the next `staging-24.11`, if you wanted to rebase it.
