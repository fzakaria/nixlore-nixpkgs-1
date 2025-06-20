From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313: cython and pyliblo with liblo throws cython-0.29.37.1 not supported for interpreter python3.13 error
Date: Fri, 20 Jun 2025 18:26:44 +0000
Message-ID: <389149.c2992471107@nixpkgs.nixlore.dev>
In-Reply-To: <389149@nixpkgs.nixlore.dev>
References: <389149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389149#issuecomment-2992471107
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it is not our fault that a library which had its last release over 10y ago is not compatible with Python 3.13.

What's needed is for someone to dig in. More error reports will not help get this resolved.

Relevant consumers are `carla` and `raysession`, if you want to reevaluate their use.
