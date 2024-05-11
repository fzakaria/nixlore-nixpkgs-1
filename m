From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsswitch: add support for overriding sudoers entries
Date: Sat, 11 May 2024 10:40:30 +0000
Message-ID: <310818.c2105671334@nixpkgs.nixlore.dev>
In-Reply-To: <310818@nixpkgs.nixlore.dev>
References: <310818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310818#issuecomment-2105671334
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether I should add a release note for this, as it is of no particular significance for most of the existing users, but maybe someone has been working around the issue through a complete override of the `environment.etc."nsswitch.conf"` attribute.
