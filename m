From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 12 Mar 2025 22:23:55 +0000
Message-ID: <388463.c2719261514@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2719261514
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed both fts-xapian & exporter
flatcurve is apparently included in dovecot now, going by the original commit message in which it was added to nixpkgs (https://github.com/NixOS/nixpkgs/commit/20a503bcf00ee09f58badc2fc88345369f849ab8) and upstream docs (https://doc.dovecot.org/main/core/plugins/fts_flatcurve.html)

`dovecot_pigeonhole_2_4` has a build failure i'm too tired to troubleshoot now, `dovecot_pigeonhole_2_3` works fine

probably gonna have to rebase all of this later, just wanted to get the code on here in case you or anyone else has a clue wrt that build failure
