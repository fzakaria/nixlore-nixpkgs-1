From: "NHAS" <NHAS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reverse_ssh
Date: Sun, 25 May 2025 02:10:22 +0000
Message-ID: <384404.c2907556311@nixpkgs.nixlore.dev>
In-Reply-To: <384404@nixpkgs.nixlore.dev>
References: <384404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384404#issuecomment-2907556311
X-GitHub-Login: NHAS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Im the maintainer of https://github.com/NHAS/reverse_ssh

SSH keys are not compiled in for the server, they are for the client. 

I dont think adding the RSSH client as a package for NixOS makes much sense, it is effectively a remote administration tool that requires its component server to do anything. 

Adding the server as its own package might be nice for security folk, or people who want to use it to manage systems. But it does have some per-requisties that might make packaging hard (I.e to get the full set of features you need a windows cross compiler, and the golang compiler installed)
