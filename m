From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/rust: fix warning "`build/.cargo/config` is deprecated"
Date: Tue, 03 Sep 2024 16:12:36 +0000
Message-ID: <339281.r2277897712@nixpkgs.nixlore.dev>
In-Reply-To: <339281@nixpkgs.nixlore.dev>
References: <339281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339281#pullrequestreview-2277897712
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks; this has been bugging me. I’m not sure if we care about supporting Rust versions prior to 1.38, but I guess people could be using them through the various overlays.
