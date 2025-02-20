From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: listen-moe
Date: Thu, 20 Feb 2025 19:22:19 +0000
Message-ID: <383729.c2672464233@nixpkgs.nixlore.dev>
In-Reply-To: <383729@nixpkgs.nixlore.dev>
References: <383729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383729#issuecomment-2672464233
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely won't be packaged since upstream is unmaintained and depends on [Electron 10](https://github.com/LISTEN-moe/desktop-app/blob/e981ae7db43fb2d017c8088ff9a5c71cccd54f22/package.json#L43), which is [EOL](https://www.electronjs.org/docs/latest/tutorial/electron-timelines).
