From: "bpavuk" <bpavuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] touche-driver: init at 0.1.2
Date: Mon, 31 Mar 2025 20:20:00 +0000
Message-ID: <385125.c2767307738@nixpkgs.nixlore.dev>
In-Reply-To: <385125@nixpkgs.nixlore.dev>
References: <385125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385125#issuecomment-2767307738
X-GitHub-Login: bpavuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @awwpotato for the review. I'll implement these changes with v0.3. v0.2 does not meet my bar regarding latency, but I don't want v0.1.2 to be merged because it requires the very first version of Android app.
v0.2 is still significant, though, because it's first attempt at backwards-compatible protocol.
It would be incredibly awesome if you reviewed my Rust code as well, on the `yggdrasil` branch. I want the project's architecture to be built in a way that allows easy port to macOS and Windows, but I also lack experience in Rust.
