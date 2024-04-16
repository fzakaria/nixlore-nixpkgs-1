From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-django-4.2.11
Date: Tue, 16 Apr 2024 05:25:28 +0000
Message-ID: <304339.c2058254194@nixpkgs.nixlore.dev>
In-Reply-To: <304339@nixpkgs.nixlore.dev>
References: <304339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304339#issuecomment-2058254194
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking upstream but it may not be related to this issue then : https://github.com/jayvdb/nose3/issues/5 still I'll mention it, apparently a fork for the nose lib is better maintained upstream and compatible with python3.12.

https://github.com/mdmintz/pynose

There has been test failures reported as well on Python 3.11 upstream : https://github.com/jayvdb/nose3/pull/4
