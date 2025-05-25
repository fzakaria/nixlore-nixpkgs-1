From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Sun, 25 May 2025 22:09:28 +0000
Message-ID: <408461.c2908117179@nixpkgs.nixlore.dev>
In-Reply-To: <408461@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#issuecomment-2908117179
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squash [Add better description and licences, copy files with install instead of cp, add normalc in maintainers](https://github.com/NixOS/nixpkgs/pull/408461/commits/fb141e80e60c21fc62e1ac683194464be243c50b) into your first commit. 

Also this still needs work: The `Binaries` directory is called relative from where y-cruncher is, so a wrapper needs to be built to accommodate it (most likely a `chdir` wrapper) since this supports both the algos as well as the Digits spot check it does at the end of computation.

Also can you test the binary on your end and report back the behavior? I have an 8th gen Intel CPU so if you have an AMD cpu or a 12th gen+ Intel cpu you can test the binary on your machine.
