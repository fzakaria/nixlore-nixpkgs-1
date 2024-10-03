From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: compile r-torch from source
Date: Thu, 03 Oct 2024 06:48:50 +0000
Message-ID: <344593.c2390650567@nixpkgs.nixlore.dev>
In-Reply-To: <344593@nixpkgs.nixlore.dev>
References: <344593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344593#issuecomment-2390650567
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `#include <csdtint>` fixed the build, and now building breaks at another file for a similar reason. I'll keep patching, but if anyone can explain why `std` is not being handled correctly, I would appreciate the help.
