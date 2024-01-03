From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 03 Jan 2024 08:23:39 +0000
Message-ID: <264621.c1874996483@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1874996483
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @CobaltCause I'd rather rebase after your PR makes it to staging. I don't feel like going through the headache of switching target branches or making more PRs at this time.

Sounds good to me!

> I did just check out your libvpl package definition. It's surprising that you don't need the laundry list of X and Wayland buildInputs that I needed to wrestle in!

Yeah, the package definition in my PR disables the tools, i.e. the programs that otherwise get installed to `$out/bin`. Which I guess raises the question, do you need/want those to exist? It seems like the main function of the package is just as a library anyway.
