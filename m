From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add support for XDP setups
Date: Tue, 06 Feb 2024 13:31:18 +0000
Message-ID: <286596.c1929613203@nixpkgs.nixlore.dev>
In-Reply-To: <286596@nixpkgs.nixlore.dev>
References: <286596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286596#issuecomment-1929613203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added two options in the latest change:

- `enableXDP` with the same default as before, but now everyone may enable it at their own discrection
- `checkConfig` as discussed
