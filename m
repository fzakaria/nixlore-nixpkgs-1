From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.6.4 -> 0.8.0
Date: Mon, 01 Apr 2024 09:21:38 +0000
Message-ID: <298589.c2029466182@nixpkgs.nixlore.dev>
In-Reply-To: <298589@nixpkgs.nixlore.dev>
References: <298589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298589#issuecomment-2029466182
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a missing `git add` on the new `Cargo.lock`, it evaluates when taking the one from https://raw.githubusercontent.com/quickwit-oss/quickwit/v0.8.0/quickwit/Cargo.lock
