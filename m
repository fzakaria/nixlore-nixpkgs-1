From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.4.3 -> unstable-2023-12-30
Date: Sun, 31 Dec 2023 11:52:01 +0000
Message-ID: <277367.r1799644680@nixpkgs.nixlore.dev>
In-Reply-To: <277367@nixpkgs.nixlore.dev>
References: <277367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277367#pullrequestreview-1799644680
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

didin't review the package only the maintainers part. Btw please clean up your commit history a bit. the `libsignal-ffi` changes can probably be squashed and the mautrix-signal changes should be squashed into one commit. nixpkgs tries to have a atomic commit history.
