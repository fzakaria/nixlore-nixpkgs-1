From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Tue, 06 May 2025 06:56:28 +0000
Message-ID: <401281.c2853469162@nixpkgs.nixlore.dev>
In-Reply-To: <401281@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#issuecomment-2853469162
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized I also need to add this to `rustc` itself -- I have a diff, but want to test, and don't have the time to run it now.
