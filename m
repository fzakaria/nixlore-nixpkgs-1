From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make luaPackages.sqlite work out of the box
Date: Wed, 29 May 2024 22:22:27 +0000
Message-ID: <315732.c2138355406@nixpkgs.nixlore.dev>
In-Reply-To: <315732@nixpkgs.nixlore.dev>
References: <315732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315732#issuecomment-2138355406
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

logically the darwin/aarch64-darwin failures shouldn't be new since the code uses the same path, I just changed it to a default. Are you able to confirm if the failures already exist on master please ?
