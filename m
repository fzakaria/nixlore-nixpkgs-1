From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Allow xwininfo to fail intermittently
Date: Wed, 28 Jan 2026 12:14:16 +0000
Message-ID: <402032.c3810968382@nixpkgs.nixlore.dev>
In-Reply-To: <402032@nixpkgs.nixlore.dev>
References: <402032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402032#issuecomment-3810968382
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `server: Last chance to match Omnom on the window list, which currently contains: LibreWolf, [...], Problem loading page — LibreWolf, [...]`

There are also various errors in the logs before the timeout, about things being blocked and failing. Might have to run that test interactively to figure out what's wrong there. I don't think it's related to this PR though.
