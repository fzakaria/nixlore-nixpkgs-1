From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ant: introduce `ant.home`, change ant home to $out/share
Date: Sat, 30 Nov 2024 02:21:41 +0000
Message-ID: <358204.c2508792147@nixpkgs.nixlore.dev>
In-Reply-To: <358204@nixpkgs.nixlore.dev>
References: <358204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358204#issuecomment-2508792147
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not very important, but to me, `ant_home` looks out of place, since not many things use snake_case inside nixpkgs.
(at least I'm not aware of many).
I would go with `antHome`, `ant-home` or just `home` (since it would be `ant.home`).
