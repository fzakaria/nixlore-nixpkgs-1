From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crabfit-api: fix Rust 1.80.0 build regression
Date: Fri, 23 Aug 2024 05:09:15 +0000
Message-ID: <335472.c2306303130@nixpkgs.nixlore.dev>
In-Reply-To: <335472@nixpkgs.nixlore.dev>
References: <335472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335472#issuecomment-2306303130
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There shouldn't be any need to update time 0.1.x — it's only 0.3.x that has the build failure.

Good catch. This PR now just bumps their copy of 0.3 `time` to the latest (and crates it depends on that `time` needed to be newer).
