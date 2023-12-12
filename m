From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.12.0 -> 1.13.1
Date: Tue, 12 Dec 2023 16:04:08 +0000
Message-ID: <270136.c1852336117@nixpkgs.nixlore.dev>
In-Reply-To: <270136@nixpkgs.nixlore.dev>
References: <270136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270136#issuecomment-1852336117
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's using electron 22 which is EOL and not receiving security updates: [endoflife.date/electron](https://endoflife.date/electron)

Oops, I forgot that they revert the [Electron 27 update](https://github.com/Foundry376/Mailspring/commit/d69e49a4ffe51dbc46ded0fc42d9f901ef31d652).
> 
> So the `knownVulnerabilities` should stay, feel free to update it to say "Vendors Electron 22.x (EOL)" or something like that instead of pointing to a particular vulnerability.

Yeah, Let's just keep it there.
