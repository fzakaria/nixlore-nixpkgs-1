From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: downgrade nodejs
Date: Sat, 16 Nov 2024 13:18:36 +0000
Message-ID: <356459.c2480558115@nixpkgs.nixlore.dev>
In-Reply-To: <356459@nixpkgs.nixlore.dev>
References: <356459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356459#issuecomment-2480558115
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could leave it as `nodejs_22` for 24.11 but unpin to `nodejs` once it becomes the default on unstable.

I’m agnostic about `all-packages.nix` – I personally prefer to keep version overrides with the definition for legibility but other people prefer to do it differently to make the override API more sensible.
