From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kabeljau: replace inkscape with cairosvg for build issues
Date: Mon, 23 Sep 2024 17:10:30 +0000
Message-ID: <343629.c2368882576@nixpkgs.nixlore.dev>
In-Reply-To: <343629@nixpkgs.nixlore.dev>
References: <343629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343629#issuecomment-2368882576
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the central Hydra build server does not use the macOS sandbox and there are many, many packages that are known to be broken with it. That’s not an argument against fixing packages that don’t build in the sandbox per se, but it does mean that fixing sandboxing issues will never result in packages building on Hydra / being cached for users that otherwise aren’t.
