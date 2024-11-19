From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Tue, 19 Nov 2024 14:21:06 +0000
Message-ID: <355486.c2485852597@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2485852597
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on macOS 15 or something older? The path to the system toolchain is apparently different on older releases. https://github.com/NixOS/nixpkgs/pull/357132 fixes it for them.
