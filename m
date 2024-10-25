From: "bakaq" <bakaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mypy: disable
Date: Fri, 25 Oct 2024 23:55:41 +0000
Message-ID: <346175.c2439055402@nixpkgs.nixlore.dev>
In-Reply-To: <346175@nixpkgs.nixlore.dev>
References: <346175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346175#issuecomment-2439055402
X-GitHub-Login: bakaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure what they mean in https://github.com/python/mypy/issues/17264 is that mypy still can't _analyse_ all features in Python 3.13, but it can still run under the Python 3.13 interpreter, which is what I think is relevant here. Feel free to correct me if that is not the case.

I stumbled on this because I found out that I can't use Flask with Python 3.13 because it has a dependency on mypy 1.11.
