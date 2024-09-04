From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [v2] rust: Write to .cargo/config.toml instead of .cargo/config
Date: Wed, 04 Sep 2024 04:33:28 +0000
Message-ID: <331167.c2327894059@nixpkgs.nixlore.dev>
In-Reply-To: <331167@nixpkgs.nixlore.dev>
References: <331167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331167#issuecomment-2327894059
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would we want to symlink `ln -s .cargo/config.toml .cargo/config ` for compatibility to cargo 1.38 and earlier proactively, or should we wait for some occurrence?

Closes #334857
