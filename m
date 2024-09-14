From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: apply armv6l patches to llvm >= 15 where applicable
Date: Sat, 14 Sep 2024 15:00:46 +0000
Message-ID: <333922.c2351022007@nixpkgs.nixlore.dev>
In-Reply-To: <333922@nixpkgs.nixlore.dev>
References: <333922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333922#issuecomment-2351022007
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update `getVersionFile` to handle duplicates and remove duplicate patches. The PR which implemented that was merged so you'll have to rebase.
