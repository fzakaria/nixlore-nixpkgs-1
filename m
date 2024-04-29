From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frr: 9.1 -> 10.0
Date: Mon, 29 Apr 2024 17:23:53 +0000
Message-ID: <304232.c2083264937@nixpkgs.nixlore.dev>
In-Reply-To: <304232@nixpkgs.nixlore.dev>
References: <304232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304232#issuecomment-2083264937
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, @thillux .
Changes from https://github.com/NixOS/nixpkgs/pull/274425 (still pending) and this frr-10 PR apply cleanly, test (OSPF) succeeds. The new wip https://github.com/NixOS/nixpkgs/pull/193981 test fails (BGP), but it fails in frr-9, too.
Maybe someone wants to test a bit more or wants to review the upstream changes.
IMO this looks good so far.
