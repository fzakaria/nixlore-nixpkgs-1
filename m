From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: update own packages to the new apple-sdk pattern
Date: Thu, 31 Oct 2024 21:56:00 +0000
Message-ID: <352719.r2409176008@nixpkgs.nixlore.dev>
In-Reply-To: <352719@nixpkgs.nixlore.dev>
References: <352719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352719#pullrequestreview-2409176008
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM except for one switch from `lib.optionals` -> `lib.optional`. `lib.optional` wraps the 2nd arg in a list, which you don't want if the 2nd arg is already a list.
