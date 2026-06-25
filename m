From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron: add ozoneFlags to passthru
Date: Thu, 25 Jun 2026 18:43:20 +0000
Message-ID: <294601.c4803066464@nixpkgs.nixlore.dev>
In-Reply-To: <294601@nixpkgs.nixlore.dev>
References: <294601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294601#issuecomment-4803066464
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New electron no longer require any ozoneFlags https://www.electronjs.org/blog/tech-talk-wayland. If anything still needed it should be handled by #487711
