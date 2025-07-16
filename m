From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Wed, 16 Jul 2025 10:20:56 +0000
Message-ID: <424180.c3077917908@nixpkgs.nixlore.dev>
In-Reply-To: <424180@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#issuecomment-3077917908
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think depending on those modules is wrong, but I suppose we should ask upstream whether they consider them to be part of the public API of their library.

Judging from https://github.com/agda/cubical/pull/1127, https://github.com/agda/cubical/pull/1222/commits/edc273813b1a9d2627bab7c29deb8b306dae613b it looks like the plan is to get rid of the Everything modules.
