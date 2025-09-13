From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal_1_14: drop
Date: Sat, 13 Sep 2025 07:34:20 +0000
Message-ID: <395500.c3287736484@nixpkgs.nixlore.dev>
In-Reply-To: <395500@nixpkgs.nixlore.dev>
References: <395500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395500#issuecomment-3287736484
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crystal 1.16 now has `Crystal::EventLoop.current.wait_readable`, and AHK_X11 is working with Crystal 1.16 and is no longer a block for dropping Crystal 1.14.
