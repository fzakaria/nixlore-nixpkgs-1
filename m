From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.375 -> 0.376
Date: Sat, 04 Nov 2023 06:46:25 +0000
Message-ID: <265382.r1713716801@nixpkgs.nixlore.dev>
In-Reply-To: <265382@nixpkgs.nixlore.dev>
References: <265382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265382#pullrequestreview-1713716801
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This package doesn't put any thing into `$out`, meaning this package isnt usable.
You should write the phases to properly build this package
