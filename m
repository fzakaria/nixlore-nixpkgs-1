From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: crun-krun
Date: Sun, 24 Nov 2024 00:59:18 +0000
Message-ID: <358585.c2495727779@nixpkgs.nixlore.dev>
In-Reply-To: <358585@nixpkgs.nixlore.dev>
References: <358585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358585#issuecomment-2495727779
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there seems to be a [krun package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/kr/krun/package.nix#L62), which [description](https://github.com/slp/krun?tab=readme-ov-file#krun---run-programs-from-your-system-in-a-microvm) reads what we want to achieve. Is this sufficient or is this issue about something else? Do we need a special wrapper around krun for containers or is the name clash an accident?
