From: "faho" <faho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 14 Jan 2025 10:23:12 +0000
Message-ID: <367229.c2589536335@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2589536335
X-GitHub-Login: faho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will the recent fixes from master still be cherry-picked into the integration branch then?

Yes, that's the plan.

> Like for instance the zellij bug for which a workaround was committed yesterday.

That bug wasn't in 4.0 to begin with (it's triggered by querying that we don't do in 4.0).
