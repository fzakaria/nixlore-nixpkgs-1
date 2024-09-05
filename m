From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.25.0 -> 1.28.0
Date: Thu, 05 Sep 2024 17:32:46 +0000
Message-ID: <339769.c2332282800@nixpkgs.nixlore.dev>
In-Reply-To: <339769@nixpkgs.nixlore.dev>
References: <339769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339769#issuecomment-2332282800
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is such a strange one. Doesn't happen for Darwin, but I could repro it on my Linux laptop. I confirmed the message wasn't saying it couldn't find rollup itself, I confirmed it wasn't saying it couldn't `require` the NodeJS requires found at the top of the rollup script, I confirmed it wasn't saying it couldn't find the NodeJS binary the shebang at the top of the script references... very unclear what it could be that isn't being found or even what it is that isn't finding it.
