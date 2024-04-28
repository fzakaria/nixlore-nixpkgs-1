From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frr: 9.1 -> 10.0
Date: Sun, 28 Apr 2024 15:52:08 +0000
Message-ID: <304232.c2081530566@nixpkgs.nixlore.dev>
In-Reply-To: <304232@nixpkgs.nixlore.dev>
References: <304232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304232#issuecomment-2081530566
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @woffs What's your opinion regarding the breaking changes list?

per-daemon conf has to be replaced by unified config. this has to be reworked in the module, but seems to simplify things.
