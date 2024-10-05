From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Sat, 05 Oct 2024 12:15:31 +0000
Message-ID: <346392.c2395037469@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2395037469
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update, @tani. Before I respond to your entire message, I'll quickly mention that I've also been testing the same patch on my own machine (8 threads, 64 GB RAM) and it seems to work, though I found another issue with the Nix expression which I've also fixed. I'll push the branch in a minute and then we can work on getting it merged to fix the immediate failure.
