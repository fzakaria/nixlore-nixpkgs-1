From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: fix build failure on aarch64-darwin
Date: Tue, 23 Jul 2024 20:43:56 +0000
Message-ID: <329204.c2246276700@nixpkgs.nixlore.dev>
In-Reply-To: <329204@nixpkgs.nixlore.dev>
References: <329204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329204#issuecomment-2246276700
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I'm an idiot. We're doing a source build on Linux now, so this expression isn't even hit. We can probably drop all the conditionals and make it Darwin only then, because it's not like there are binaries for other systems anyway.
