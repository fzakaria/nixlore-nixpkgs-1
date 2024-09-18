From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Enable cgroups delegation
Date: Wed, 18 Sep 2024 06:29:00 +0000
Message-ID: <339310.c2357610966@nixpkgs.nixlore.dev>
In-Reply-To: <339310@nixpkgs.nixlore.dev>
References: <339310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339310#issuecomment-2357610966
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. I'll send a follow-up OOMAjust score. For MemoryMin, I need to do more instrumentation to find the correct value.
Luckily, the evaluation happens on the client, but I need to check if, for example, it needs an extra buffer when large files are sent over to be added to the store.
