From: "wxyangf" <wxyangf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python_module/fastapi does not expose the CLI program
Date: Sat, 29 Jun 2024 00:20:58 +0000
Message-ID: <311161.c2197792779@nixpkgs.nixlore.dev>
In-Reply-To: <311161@nixpkgs.nixlore.dev>
References: <311161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311161#issuecomment-2197792779
X-GitHub-Login: wxyangf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this as well, worked around it by making a python venv and installing fastapi in the venv via pip temporarily (remember to use `virtualenv venv` so it contains its own pip and installs properly within the venv install of trying to install in your store)
