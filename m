From: "viscountexx" <viscountexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickshell: fails to launch on aarch64-linux
Date: Wed, 02 Jul 2025 16:41:24 +0000
Message-ID: <420685.c3028537159@nixpkgs.nixlore.dev>
In-Reply-To: <420685@nixpkgs.nixlore.dev>
References: <420685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420685#issuecomment-3028537159
X-GitHub-Login: viscountexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a bit to figure out how to build it locally while still allowing a pull from the binary cache for all the dependencies (Raspberry pi 4 was NOT meant to build all of perl), but now that I have: Yes it does. So this is a Hydra issue I guess???
