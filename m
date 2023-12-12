From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.12.0 -> 1.13.1
Date: Tue, 12 Dec 2023 15:52:44 +0000
Message-ID: <270136.c1852314353@nixpkgs.nixlore.dev>
In-Reply-To: <270136@nixpkgs.nixlore.dev>
References: <270136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270136#issuecomment-1852314353
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's using electron 22 which is EOL and not receiving security updates: https://endoflife.date/electron

So the `knownVulnerabilities` should stay, feel free to update it to say "Vendors Electron 22.x (EOL)" or something like that instead of pointing to a particular vulnerability.
