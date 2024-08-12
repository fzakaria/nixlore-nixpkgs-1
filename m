From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Mon, 12 Aug 2024 11:22:04 +0000
Message-ID: <332592.c2283703412@nixpkgs.nixlore.dev>
In-Reply-To: <332592@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#issuecomment-2283703412
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do there is a way to reuse the flake output in nixpkgs ?

Not without import-from-derivation (IFD) which is disallowed in nixpkgs.
