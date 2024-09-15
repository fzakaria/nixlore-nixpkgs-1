From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] fetchers: uniformly support the `hash` attribute
Date: Sun, 15 Sep 2024 23:52:18 +0000
Message-ID: <342173.c2351839336@nixpkgs.nixlore.dev>
In-Reply-To: <342173@nixpkgs.nixlore.dev>
References: <342173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342173#issuecomment-2351839336
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Note to self: give `fetchipfs` the same treatment, its logic fails to reject `{ hash = lib.fakeHash; sha256 = lib.fakeSha256; }`~~
Done
