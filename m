From: "frozenkro" <frozenkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Set literal NIX_PATH in 'other distro' docs
Date: Fri, 02 Aug 2024 23:54:25 +0000
Message-ID: <331433.c2266270394@nixpkgs.nixlore.dev>
In-Reply-To: <331433@nixpkgs.nixlore.dev>
References: <331433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331433#issuecomment-2266270394
X-GitHub-Login: frozenkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk updated PR. I just removed the variable from the command, as you mentioned it is just an override of the existing config. The command works fine without setting NIX_PATH at all.

Also, this could just be an issue with my system, but setting `NIX_PATH=channel:nixpkgs-unstable` during the install command didn't seem to set the path properly. Docs only seem to include local paths and URLs for this var, if there is something I'm missing I'd be interested to know more.
