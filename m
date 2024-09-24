From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bluez-no-python: init
Date: Tue, 24 Sep 2024 15:36:59 +0000
Message-ID: <344094.c2371657299@nixpkgs.nixlore.dev>
In-Reply-To: <344094@nixpkgs.nixlore.dev>
References: <344094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344094#issuecomment-2371657299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I heard on the issue, the problem is to build a pythonless bluez so that Python can be built with Bluetooth support.

But if we use a bluetooth-less Python, e.g. `python3Minimal`, to build bluez that would also break the dependency cycle.
