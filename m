From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: remove fixed timeout and use notify service type
Date: Thu, 15 Feb 2024 03:42:25 +0000
Message-ID: <288166.c1945316209@nixpkgs.nixlore.dev>
In-Reply-To: <288166@nixpkgs.nixlore.dev>
References: <288166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288166#issuecomment-1945316209
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does anyone here have a database that takes longer than a second to start up that can test this?

this looks fine but it would be really nice if we could practically test this

if not... i guess we merge and rely on logic
