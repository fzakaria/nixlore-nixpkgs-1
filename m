From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Write config.toml not config
Date: Sun, 23 Jun 2024 21:23:41 +0000
Message-ID: <321095.c2185327380@nixpkgs.nixlore.dev>
In-Reply-To: <321095@nixpkgs.nixlore.dev>
References: <321095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321095#issuecomment-2185327380
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try busting the hash with `lib.fakeHash` to ensure the hashes were the same before and after?
