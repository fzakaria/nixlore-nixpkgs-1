From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: all outPaths should be evaluate-able
Date: Fri, 15 Dec 2023 00:44:28 +0000
Message-ID: <273794.c1857092234@nixpkgs.nixlore.dev>
In-Reply-To: <273794@nixpkgs.nixlore.dev>
References: <273794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273794#issuecomment-1857092234
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our conditional platform logic exists only because we do not have a platform specific to Jetson and instead re-use aarch64-linux

H'm. On that note, `cudaSupport` and `cudaCapabilities` effectively are part of the "real" platform
