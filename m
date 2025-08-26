From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Tue, 26 Aug 2025 19:45:47 +0000
Message-ID: <306767.c3225517782@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-3225517782
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t want to wade into the discussion about whether this constitutes warez we shouldn’t be trying to package at all, but there is seriously no way we can merge a derivative work of a byte‐for‐byte decompilation as `lib.licenses.free` and built on Hydra. It must be `lib.licenses.unfree`.
