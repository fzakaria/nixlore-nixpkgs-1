From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: arguments cannot be passed to compositor binaries
Date: Tue, 17 Jun 2025 15:15:24 +0000
Message-ID: <417468.c2980783277@nixpkgs.nixlore.dev>
In-Reply-To: <417468@nixpkgs.nixlore.dev>
References: <417468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417468#issuecomment-2980783277
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--` is not present on the resulting command line, so uwsm behaves as written.

BTW, `-S` is no longer needed, it is the default behavior now.
