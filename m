From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPythonPrograms does not work on scripts
Date: Thu, 23 Nov 2023 06:07:47 +0000
Message-ID: <269198.c1823859710@nixpkgs.nixlore.dev>
In-Reply-To: <269198@nixpkgs.nixlore.dev>
References: <269198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269198#issuecomment-1823859710
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cross line in the hook is not relevant for non-pythpn scripts because it changes the shebang.
