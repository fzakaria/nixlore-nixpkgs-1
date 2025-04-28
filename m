From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.2.8
Date: Mon, 28 Apr 2025 17:03:27 +0000
Message-ID: <402539.c2835910594@nixpkgs.nixlore.dev>
In-Reply-To: <402539@nixpkgs.nixlore.dev>
References: <402539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402539#issuecomment-2835910594
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea. Chromium is an optional dep. It's so heavy and shouldn't be bundled.
