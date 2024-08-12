From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: apply armv6l patches to llvm >= 15 where applicable
Date: Mon, 12 Aug 2024 05:51:25 +0000
Message-ID: <333922.c2283156531@nixpkgs.nixlore.dev>
In-Reply-To: <333922@nixpkgs.nixlore.dev>
References: <333922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333922#issuecomment-2283156531
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was just wondering because there's work to slim down our patches by removing duplicates and changing `getVersionFile` to branch based on the file path and version.
