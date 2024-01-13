From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [jupyter-notebook] regression: command mode keyboard shortcuts broke with jupyterlab-4.0.7
Date: Sat, 13 Jan 2024 10:14:12 +0000
Message-ID: <280539.c1890405885@nixpkgs.nixlore.dev>
In-Reply-To: <280539@nixpkgs.nixlore.dev>
References: <280539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280539#issuecomment-1890405885
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was my first thought, however, it does not reproduce in an ubuntu docker container, (`docker run -ti ubuntu`, `apt install python-pip`, `pip install notebook`). This suggests that there is an issue being exposed by nix's packaging of it somehow. This might still be a juptyerlab issue but it seems we should try and identify the underlying cause.
