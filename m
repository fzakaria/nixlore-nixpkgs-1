From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Python-Control and Python-Slycot with Slicot-Library
Date: Sun, 15 Jun 2025 02:45:38 +0000
Message-ID: <416787.c2973445988@nixpkgs.nixlore.dev>
In-Reply-To: <416787@nixpkgs.nixlore.dev>
References: <416787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416787#issuecomment-2973445988
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first one doesn't look so bad. You should use `tag = version` though and `build-system` as well as `dependencies`.
For the second one, I suggest using the normal `pyproject = true` but setting `dontUseCmakeConfigure = true`.
