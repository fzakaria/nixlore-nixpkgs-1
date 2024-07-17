From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: avoid top-level `with` expressions
Date: Wed, 17 Jul 2024 18:22:52 +0000
Message-ID: <327991.c2233970012@nixpkgs.nixlore.dev>
In-Reply-To: <327991@nixpkgs.nixlore.dev>
References: <327991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327991#issuecomment-2233970012
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk: on this one, I decided to try `lib.` in front of each usage except for pervasive usages.
