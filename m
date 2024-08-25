From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Sun, 25 Aug 2024 16:24:23 +0000
Message-ID: <337285.c2308913879@nixpkgs.nixlore.dev>
In-Reply-To: <337285@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#issuecomment-2308913879
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Is this used internally for the build or for end users? If the former, the packages should be added to the build environment and `patchShebangs` used. If the latter, `buildPythonApplication` or `makeWrapper` are more appropriate.~~

Never mind, I guess this is a program that itself produces a script as output? Maybe this is the best way then? It’s weird though. It should at least be a proper `.patch` file.
