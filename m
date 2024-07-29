From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PySide6 rebuilds Qt WebEngine
Date: Mon, 29 Jul 2024 10:18:28 +0000
Message-ID: <330736.c2255546995@nixpkgs.nixlore.dev>
In-Reply-To: <330736@nixpkgs.nixlore.dev>
References: <330736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330736#issuecomment-2255546995
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I mean is, for scripts it should work fine because they manage their own `PYTHONPATH`, right? And since Python is just used for the WebEngine build, it shouldn’t be propagating any actual non‐script Python packages; everything it pulls in should be an application.
