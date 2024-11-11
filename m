From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyglot: init at version 3.5.1
Date: Mon, 11 Nov 2024 20:33:11 +0000
Message-ID: <316541.c2468975841@nixpkgs.nixlore.dev>
In-Reply-To: <316541@nixpkgs.nixlore.dev>
References: <316541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316541#issuecomment-2468975841
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is an error on startup
> [...]

Yeah I've been trying to figure it out since I packaged it. I just learned about the lib.makeLibraryPath function and all that, so I actually was able to fix it by explicitly adding it to the LD_LIBRARY_PATH.
