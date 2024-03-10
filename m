From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marimo: init at 0.3.3
Date: Sun, 10 Mar 2024 19:56:05 +0000
Message-ID: <294793.c1987345066@nixpkgs.nixlore.dev>
In-Reply-To: <294793@nixpkgs.nixlore.dev>
References: <294793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294793#issuecomment-1987345066
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, is there any reason someone might want to use the package as a python package (so actually importing stuff from it) or is it just used as a framework for running the code?

If it's just for running, I'd say that you should just use `buildPythonApplication` directly, and move the package to `pkgs/by-name`
