From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/rust: fix warning "`build/.cargo/config` is deprecated"
Date: Tue, 03 Sep 2024 17:03:48 +0000
Message-ID: <339281.c2327022842@nixpkgs.nixlore.dev>
In-Reply-To: <339281@nixpkgs.nixlore.dev>
References: <339281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339281#issuecomment-2327022842
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one would break the Cargo hashes, so I think we should close in favour of the earlier one. Thanks for taking a crack at this annoying problem anyway!
