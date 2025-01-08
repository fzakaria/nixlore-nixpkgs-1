From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fractal v9
Date: Wed, 08 Jan 2025 08:00:31 +0000
Message-ID: <371718.c2576984841@nixpkgs.nixlore.dev>
In-Reply-To: <371718@nixpkgs.nixlore.dev>
References: <371718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371718#issuecomment-2576984841
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails due to `(signal: 9, SIGKILL: kill)`, I don't think the build would do that to itself.

Run `dmesg | grep 'Out of memory'` to check for out-of-memory kills by the kernel.
