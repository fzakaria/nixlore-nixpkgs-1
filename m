From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: 1.3.0 -> 3.1.0
Date: Sat, 26 Apr 2025 00:48:48 +0000
Message-ID: <389393.r2795594792@nixpkgs.nixlore.dev>
In-Reply-To: <389393@nixpkgs.nixlore.dev>
References: <389393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389393#pullrequestreview-2795594792
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This will probably break `xeus-cling`; see https://github.com/jupyter-xeus/xeus-cling?tab=readme-ov-file#dependencies

If `xeus` really needs this, we might need to package separate `xeus-zmq` for 1.x and 3.x
