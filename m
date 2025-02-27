From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.systemdunitparser: init at 0.3
Date: Thu, 27 Feb 2025 14:59:47 +0000
Message-ID: <385337.c2688215096@nixpkgs.nixlore.dev>
In-Reply-To: <385337@nixpkgs.nixlore.dev>
References: <385337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385337#issuecomment-2688215096
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done

You need to also add it to `pkgs/top-level/python-packages.nix`

> But I do not know how to build it now

Try the `pkgs.python3Packages.systemdunitparser` attribute
