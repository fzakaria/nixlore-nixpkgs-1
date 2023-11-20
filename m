From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Mon, 20 Nov 2023 21:25:57 +0000
Message-ID: <264877.c1819827357@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1819827357
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about only disabling the ffado mixer in the package where it would cause a dependency cycle instead of by default? That would mean it would still work if the flag is enabled globally via an overlay (and would avoid having to do that or manually enabling it in the first place for people who want the mixer), and preserve it being there.
