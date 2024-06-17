From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: fix version script with lld 17+
Date: Mon, 17 Jun 2024 06:21:49 +0000
Message-ID: <320433.c2172379247@nixpkgs.nixlore.dev>
In-Reply-To: <320433@nixpkgs.nixlore.dev>
References: <320433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320433#issuecomment-2172379247
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Love to see it, a lot of PR's are like this one with `pkgsLLVM`. Pretty much the no. 1 most common issue.

patching the linker to change behavior seems almost preferable to having to litter the code and waste time fixing all of these
