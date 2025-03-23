From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "expat: 2.6.4 -> 2.7.0"
Date: Sun, 23 Mar 2025 09:06:40 +0000
Message-ID: <392267.c2746102765@nixpkgs.nixlore.dev>
In-Reply-To: <392267@nixpkgs.nixlore.dev>
References: <392267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392267#issuecomment-2746102765
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should at least pick the security fix?

Unfortunately, https://github.com/libexpat/libexpat/issues/980#issuecomment-2734559744 says security fix pr broke test.
