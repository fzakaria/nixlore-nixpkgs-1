From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Wed, 26 Mar 2025 08:05:30 +0000
Message-ID: <392992.c2753533351@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2753533351
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felixsinger I couldn’t revert that specific commit since it would involve the cascade of dependent commits, however, resetting to `099a565131400cc3ad42b5eff61bf8516f17cd03`, the commit just before the merge, I was able to successfully build/run `result/bin/mumble`.
