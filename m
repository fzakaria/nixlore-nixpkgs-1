From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beef: init at 0.43.5
Date: Sun, 02 Mar 2025 09:21:02 +0000
Message-ID: <344933.c2692639129@nixpkgs.nixlore.dev>
In-Reply-To: <344933@nixpkgs.nixlore.dev>
References: <344933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344933#issuecomment-2692639129
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems to only support building for aarch64 devices that are ios or android. This is why I only specified the x86_64 platforms.
The broken predicate just tells the user that even if the platform is supported by upstream, the program doesn't build on nixpkgs with that platform.
