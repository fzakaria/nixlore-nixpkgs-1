From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable: 0.6.1 -> 0.6.2
Date: Sat, 24 Feb 2024 22:16:24 +0000
Message-ID: <290247.c1962744616@nixpkgs.nixlore.dev>
In-Reply-To: <290247@nixpkgs.nixlore.dev>
References: <290247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290247#issuecomment-1962744616
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why this introduces so many rebuilds?

All Rust builds depend on `cargo-auditable`, IIRC.

> Should this go to staging :thinking: :eyes: 

Yup. Guess it would be best to just switch this PR to staging.
