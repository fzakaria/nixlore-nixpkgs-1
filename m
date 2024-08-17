From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 14:58:57 +0000
Message-ID: <335277.c2294883257@nixpkgs.nixlore.dev>
In-Reply-To: <335277@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#issuecomment-2294883257
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, AFAICT this `xxd` is strictly better in terms of performance, testing, and code cleanliness. So I’d rather do nothing at all than that. (But I guess my most preferred option is just to set the priorities so that this wins when `pkgs.vim` and `pkgs.xxd` are both in an environment? And then we can figure out if we even want Vim to ship `xxd` later.)
