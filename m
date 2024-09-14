From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ml-dtypes: 0.4.0 -> 0.5.0
Date: Sat, 14 Sep 2024 13:39:56 +0000
Message-ID: <341642.r2304446287@nixpkgs.nixlore.dev>
In-Reply-To: <341642@nixpkgs.nixlore.dev>
References: <341642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341642#pullrequestreview-2304446287
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't we need to add `pythonRelaxDepsHook` for `pythonRelaxDeps` to work? Maybe relaxing deps wasn't required in the first place.
