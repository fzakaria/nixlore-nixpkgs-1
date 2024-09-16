From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Mon, 16 Sep 2024 11:57:23 +0000
Message-ID: <342072.c2352712170@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#issuecomment-2352712170
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Oh, the optimizations made nixpkgs evaluation _faster_ by 5.74% overall.~~
~~That would be a compelling reason to convert all the fetchers, even those which already handle `hash` (correctly)~~
Edit: not really, that turned out to be within ofborg's measurement noise.

PS: pushing the optimizations I wrote before lunch, let's see whether this improves things further.
