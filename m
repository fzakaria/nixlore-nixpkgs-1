From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313.pkgs.installer: Fix build
Date: Sat, 10 Feb 2024 16:02:12 +0000
Message-ID: <287761.c1937051006@nixpkgs.nixlore.dev>
In-Reply-To: <287761@nixpkgs.nixlore.dev>
References: <287761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287761#issuecomment-1937051006
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant that `pygobject3` depends on `installer`. So when I tried to build `python313.pkgs.pygobject3` to test https://github.com/pygobject/pygobject-stubs/pull/167 with [PEP 702](https://peps.python.org/pep-0702/), it failed on installer depencency.
