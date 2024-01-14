From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/parsedmarc: Fix build and runtime
Date: Sun, 14 Jan 2024 15:57:31 +0000
Message-ID: <280940.c1890990450@nixpkgs.nixlore.dev>
In-Reply-To: <280940@nixpkgs.nixlore.dev>
References: <280940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280940#issuecomment-1890990450
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~1400 rebuilds on each -linux, ~600 on each -darwin. Likely a result from touching the elasticsearch module.

But going through a staging cycle to get the propagation fixed on master seems unreasonable.
