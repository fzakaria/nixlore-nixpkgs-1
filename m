From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arouteserver: init at 1.23.1
Date: Mon, 06 Jan 2025 11:26:38 +0000
Message-ID: <353218.c2572915355@nixpkgs.nixlore.dev>
In-Reply-To: <353218@nixpkgs.nixlore.dev>
References: <353218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353218#issuecomment-2572915355
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless of updates, tests running in nixpkgs shouldn't do such checks.  They do only harm here (spurious failures).  In upstream CI perhaps but nowhere else.
