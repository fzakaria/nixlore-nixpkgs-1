From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix-tlspol: fix postfix group membership
Date: Sat, 28 Jun 2025 21:28:27 +0000
Message-ID: <418568.c3016056933@nixpkgs.nixlore.dev>
In-Reply-To: <418568@nixpkgs.nixlore.dev>
References: <418568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418568#issuecomment-3016056933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, that regressed, because postfix cannot be a member in a transient group apparently.
