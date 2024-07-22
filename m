From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graylog-5_2: 5.2.7 -> 5.2.9
Date: Mon, 22 Jul 2024 23:43:47 +0000
Message-ID: <327730.c2243992198@nixpkgs.nixlore.dev>
In-Reply-To: <327730@nixpkgs.nixlore.dev>
References: <327730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327730#issuecomment-2243992198
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Since https://github.com/NixOS/nixpkgs/pull/324698 has not yet been backported to `release-24.05` (see also: https://github.com/NixOS/nixpkgs/pull/329274), cherry-picking commit [7a8a2ee](https://github.com/NixOS/nixpkgs/commits/7a8a2eead7072ad66fb203eac21cb9d8d86ac110) fails.
Adjusting this commit (e.g., by dropping changes for `graylog/6_0.nix`) risks breaking Graylog 6.0 if the backports are merged in incorrect order. Therefore, I suggest waiting until aforementioned backport is applied and then backport this PR.
