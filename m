From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freshBootstrapTools: refactor to use callPackage style for Linux
Date: Sat, 03 Aug 2024 01:11:39 +0000
Message-ID: <331878.r2216567148@nixpkgs.nixlore.dev>
In-Reply-To: <331878@nixpkgs.nixlore.dev>
References: <331878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331878#pullrequestreview-2216567148
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks great, I see there's references to GCC which probably will have to be changed if we ever support bootstrapping nixpkgs from a non-GCC system. But aside that, I ran the command and compared against master and no change.

Reviewed-by: RossComputerGuy <RossComputerGuy@users.noreply.github.com>
