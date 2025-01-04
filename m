From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wezterm: 20240203-110809-5046fc22 -> 0-unstable-2025-01-03
Date: Sat, 04 Jan 2025 15:15:40 +0000
Message-ID: <370838.c2571331017@nixpkgs.nixlore.dev>
In-Reply-To: <370838@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838#issuecomment-2571331017
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We also need to decide what to do for 24.11.
> 
> I would set `knownVulnerabilities` for the stable branches, since it does seem that there are a few breaking changes in the `main` branch.

I think users would rather prefer "breaking changes" than having to compile wezterm from source. It's a terminal after all and not some server application or language interpreter.
