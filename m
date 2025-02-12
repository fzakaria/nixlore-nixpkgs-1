From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Wed, 12 Feb 2025 23:01:56 +0000
Message-ID: <363533.c2655030035@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-2655030035
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please have it so you can configure the console while it's disabled? For people that only want to use something like Ly and greetd to drop them into a shell instead of agetty
