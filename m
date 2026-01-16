From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Fri, 16 Jan 2026 13:04:52 +0000
Message-ID: <363533.c3759943069@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-3759943069
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhm, is there a way to have both the ability to disable virtual consoles while not breaking containers? I think disabling the linux vts is a reasonable thing to ask.

Yes `container-getty@service` just need to be there.   Which is already achieved by not making the getty module conditional on the console module like you suggested.

opened a WIP pr here: https://github.com/NixOS/nixpkgs/pull/480686
