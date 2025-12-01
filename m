From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.4
Date: Mon, 01 Dec 2025 03:46:04 +0000
Message-ID: <400559.r3523053638@nixpkgs.nixlore.dev>
In-Reply-To: <400559@nixpkgs.nixlore.dev>
References: <400559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400559#pullrequestreview-3523053638
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some changes i would recommend
https://github.com/kuflierl/NUR/compare/be8b96c41be22cdfa09f701ae50675990991481e...updates
(It should be possible to just apply the diff since i kept the nixpkgs package layout)

Doing it using cargoLock is recommended in the nixpkgs manual
