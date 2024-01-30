From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: rename from du-dust
Date: Tue, 30 Jan 2024 00:11:54 +0000
Message-ID: <282233.c1915806346@nixpkgs.nixlore.dev>
In-Reply-To: <282233@nixpkgs.nixlore.dev>
References: <282233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282233#issuecomment-1915806346
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bit of digging as to why it can be renamed now:
- 2018 April: The `dust` attribute was already taken by https://github.com/pixie-lang/dust: https://github.com/NixOS/nixpkgs/pull/39123
- 2022 May: The previous `dust` gets removed and turned into an alias: https://github.com/NixOS/nixpkgs/pull/169664
- 2023 October: The aliases added before 2023 get cleaned up: https://github.com/NixOS/nixpkgs/pull/258462, making the `dust` attribute up for grabs :)
