From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Envision - fails to build profile for WMR with missing dependencies message
Date: Sat, 05 Oct 2024 01:44:25 +0000
Message-ID: <346546.c2394854725@nixpkgs.nixlore.dev>
In-Reply-To: <346546@nixpkgs.nixlore.dev>
References: <346546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346546#issuecomment-2394854725
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, I'm now having issues with envision saying that it's missing `boost`, despite building Monado WMR just fine. As such, envision will be wrapped to run with the `-d` option permanently set.
