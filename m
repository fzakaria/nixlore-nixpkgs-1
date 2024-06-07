From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] signal-desktop: 7.10.0 -> 7.11.1
Date: Fri, 07 Jun 2024 23:50:20 +0000
Message-ID: <317437.c2155702871@nixpkgs.nixlore.dev>
In-Reply-To: <317437@nixpkgs.nixlore.dev>
References: <317437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317437#issuecomment-2155702871
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only change the version for `x86_64-linux` here, `aarch64-linux` uses this [community repo](https://github.com/0mniteck/Signal-Desktop-Mobian) which is still on version 7.5.1.
