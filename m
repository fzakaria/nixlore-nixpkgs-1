From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] qq: enable wayland-ime
Date: Sun, 01 Sep 2024 10:38:55 +0000
Message-ID: <338760.c2323279234@nixpkgs.nixlore.dev>
In-Reply-To: <338760@nixpkgs.nixlore.dev>
References: <338760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338760#issuecomment-2323279234
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this requires text-input-v1, while gnome doesn't support. We could enable now but change to text-input-v3 when support for that lands in electron per https://github.com/electron/electron/issues/33662
