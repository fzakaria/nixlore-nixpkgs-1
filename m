From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Tue, 12 Dec 2023 12:39:37 +0000
Message-ID: <273383.c1851959194@nixpkgs.nixlore.dev>
In-Reply-To: <273383@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#issuecomment-1851959194
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does ofborg try to compile for aarch64-darwin, if `meta.platforms` is set to `lib.platforms.linux`?
