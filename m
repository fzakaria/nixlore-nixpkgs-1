From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.ffmpeg-python on Darwin
Date: Tue, 23 Apr 2024 00:05:57 +0000
Message-ID: <269705.c2071150184@nixpkgs.nixlore.dev>
In-Reply-To: <269705@nixpkgs.nixlore.dev>
References: <269705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269705#issuecomment-2071150184
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be working now — I just built this package locally on f685a63133f8c87962626710f8d7344ae3bcf60a on aarch64-darwin and it is building in Hydra as well https://hydra.nixos.org/build/256945333.

Closing; @al3xtjames please reopen if you're still experiencing this.
