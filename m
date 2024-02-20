From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: 202206021410 -> 202312181441
Date: Tue, 20 Feb 2024 18:10:36 +0000
Message-ID: <286421.c1954792865@nixpkgs.nixlore.dev>
In-Reply-To: <286421@nixpkgs.nixlore.dev>
References: <286421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286421#issuecomment-1954792865
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm not sure what was going on with the X11 shared library error.

I also can't reproduce the dependency on `npm`: I've tried using `nix-store --query` to list the dependencies recursively, and  I don't see `npm` or `node` anywhere. Can you give me more information on what you're doing and what the error message is?
