From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs#kmail fails to launch -- The Email program encountered a fatal error and will terminate now. The error was: Unable to obtain agent type ''.
Date: Sat, 27 Jul 2024 22:06:51 +0000
Message-ID: <266565.c2254266119@nixpkgs.nixlore.dev>
In-Reply-To: <266565@nixpkgs.nixlore.dev>
References: <266565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266565#issuecomment-2254266119
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what the `programs.kde-pim` option was added for, that's currently the only recommended way to get the required Akonadi services running.
