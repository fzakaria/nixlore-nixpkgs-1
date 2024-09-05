From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.5.1 -> 3.5.2
Date: Thu, 05 Sep 2024 18:43:07 +0000
Message-ID: <338250.c2332409417@nixpkgs.nixlore.dev>
In-Reply-To: <338250@nixpkgs.nixlore.dev>
References: <338250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338250#issuecomment-2332409417
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just don't understand how a dart upgrade could have anything to do with Ruby not finding a C++ symbol from v8.

I'm not sure either but as it worked in the previous update, I assume something is causing this PR to fail on aarch64. If you're able to build on aarch64-linux then that's good at least. Although it might be good to fix it in this PR in case Hydra or other people get this error from cascading rebuilds. I'm doing this on my Ampere Altra Q64-22 system which is the same system I used previously.

Previous update where it worked: https://github.com/NixOS/nixpkgs/pull/334510#issuecomment-2306372935
