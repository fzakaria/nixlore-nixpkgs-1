From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Wed, 09 Jul 2025 04:59:06 +0000
Message-ID: <421200.c3051120819@nixpkgs.nixlore.dev>
In-Reply-To: <421200@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#issuecomment-3051120819
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How should be program be run?  It seems stuck on my x86_64-linux machine when running `jib --version`.

It's recommended that you add some tests, at least a versionCheckHook.
