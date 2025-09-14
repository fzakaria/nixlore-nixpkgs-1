From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustic: Mount command not working
Date: Sun, 14 Sep 2025 08:45:41 +0000
Message-ID: <408706.c3289358487@nixpkgs.nixlore.dev>
In-Reply-To: <408706@nixpkgs.nixlore.dev>
References: <408706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408706#issuecomment-3289358487
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is behind a `mount` [cargo feature](https://github.com/rustic-rs/rustic/blob/f6890c19cf455faefe3fb354515c431a7b00b371/Cargo.toml#L29) and it's not enabled by default
