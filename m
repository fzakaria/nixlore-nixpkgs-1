From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.monty: cleanup & add missing test dependency
Date: Sun, 16 Feb 2025 21:21:18 +0000
Message-ID: <382662.r2619720551@nixpkgs.nixlore.dev>
In-Reply-To: <382662@nixpkgs.nixlore.dev>
References: <382662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382662#pullrequestreview-2619720551
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postPatch` can be dropped, `tqdm` is no longer a required dependency, `optional-dependencies` should be set, and the disabled tests were fixed.
