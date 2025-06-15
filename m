From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: Unable to initialise group call
Date: Sun, 15 Jun 2025 12:59:11 +0000
Message-ID: <412646.c2973806839@nixpkgs.nixlore.dev>
In-Reply-To: <412646@nixpkgs.nixlore.dev>
References: <412646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412646#issuecomment-2973806839
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this issue might occur if you do not give signal permission to use the camera.

Nice digging, I can reproduce it with the camera disabled. Since it also affects the `-bin` version then it's not really a problem with nixpkgs packaging, could you report the issue to the upstream repository?
