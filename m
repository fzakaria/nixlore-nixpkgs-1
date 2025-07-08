From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] redis: 7.2.9 -> 7.2.10
Date: Tue, 08 Jul 2025 15:40:12 +0000
Message-ID: <423450.c3049444183@nixpkgs.nixlore.dev>
In-Reply-To: <423450@nixpkgs.nixlore.dev>
References: <423450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423450#issuecomment-3049444183
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-linux passed for me!

It seems like there’s something random in the `checkPhase` that’s affecting the build, but I couldn’t find any clues about it. I tried rebuilding it and didn’t encounter any issues. 

Given that the previous version has an RCE vulnerability, I suggest we merge this for now and monitor it further.
