From: "Joelgranados" <Joelgranados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update linux version to 6.11
Date: Tue, 03 Dec 2024 07:37:53 +0000
Message-ID: <354727.c2513763875@nixpkgs.nixlore.dev>
In-Reply-To: <354727@nixpkgs.nixlore.dev>
References: <354727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354727#issuecomment-2513763875
X-GitHub-Login: Joelgranados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems like a good thing to do. I have a couple of questions before I go and change it once more.
1. How does the PR process for this package work? What I don't have clear is what is the criteria for the PR to go into master nix? I can change it now, but in a month and a half, the Linux kernel will have moved again and then we are back in the situation of having to updated it.
2. The PR is against master, but I do not really know if that is the right place to put it. Should I make one for 24.05? the next release? Should it stay on master.
Thx
