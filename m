From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Wed, 22 Jan 2025 12:39:13 +0000
Message-ID: <351516.c2607142592@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2607142592
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The slowdown is a known thing that happens with gamescope, and is exactly why gamescope wants to be granted CAP_SYS_NICE and why nixos has the `capSysNice = true;` option for gamescope. 

That's not the topic of this bug; the topic of this bug is that the `capSysNice = true;` flag for gamescope in nixos prevents you using gamescope to launch steam games.
