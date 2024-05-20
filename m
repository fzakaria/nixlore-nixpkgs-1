From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Mon, 20 May 2024 14:08:40 +0000
Message-ID: <312900.c2120539248@nixpkgs.nixlore.dev>
In-Reply-To: <312900@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#issuecomment-2120539248
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, there is a first time for everyone, and people trying this for the first time will most likely run into friction. I still prefer exposing users to the detail of "adding a udev rule to the system config" then to "enable the _some_ magical configuration via `programs.xyz.enable = true`. However, this is purely my own take on the matter.

This is a huge problem of NixOS I think. This distro is really painful for new users. I want NixOS to become more popular, but it is impossible with current system design and attitude towards newbies.

> > This program needs additional feature to add macos device detection
> 
> What would that be?

Idk. I asked the darwin maintainers, they said that the program needs to detect devices darwin-way like. There is no udev rules on macOS.
