From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyglot: init at version 3.5.1
Date: Sun, 09 Jun 2024 02:40:08 +0000
Message-ID: <316541.r2106054553@nixpkgs.nixlore.dev>
In-Reply-To: <316541@nixpkgs.nixlore.dev>
References: <316541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316541#pullrequestreview-2106054553
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah this looks good. If you can't get it to build on darwin just set meta.platforms back to linux.

@ofborg build polyglot

Reviewed-by: jtbx <jtbx@users.noreply.github.com>
