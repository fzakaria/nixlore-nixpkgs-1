From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valkey default package for redis service
Date: Fri, 27 Feb 2026 15:22:27 +0000
Message-ID: <310061.c3973522662@nixpkgs.nixlore.dev>
In-Reply-To: <310061@nixpkgs.nixlore.dev>
References: <310061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310061#issuecomment-3973522662
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pinging maintainer @debtquity <https://github.com/debtquity>, who was added three weeks ago in #486588 <https://github.com/NixOS/nixpkgs/pull/486588> and might have an opinion.

hi @tomadachi94 - As the two projects slowly diverge, configuring `services.redis.package` to use `valkey` as _default_ may cause confusion or frustration. I would rather leave it up to the user to decide whether or not to swap redis for valkey.
