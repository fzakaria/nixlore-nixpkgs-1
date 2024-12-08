From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Sun, 08 Dec 2024 23:37:06 +0000
Message-ID: <356796.c2526496212@nixpkgs.nixlore.dev>
In-Reply-To: <356796@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#issuecomment-2526496212
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, while messing with this more, i also noticed the status test is extremely flaky, and i will have to fix that too. While trying to do so, i found a bug in apparmor upstream: https://gitlab.com/apparmor/apparmor/-/issues/470

I Will continue work on this tomorrow.
