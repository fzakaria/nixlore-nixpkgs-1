From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: mark as broken on x86_64-darwin
Date: Wed, 31 Jul 2024 22:42:08 +0000
Message-ID: <331373.c2261578683@nixpkgs.nixlore.dev>
In-Reply-To: <331373@nixpkgs.nixlore.dev>
References: <331373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331373#issuecomment-2261578683
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aw that's a shame, that would leave the only working platform as x86_64-linux. There's no use running DMD on an arm system since it can't generate arm code.
