From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unreferenced patch files
Date: Thu, 02 May 2024 17:37:04 +0000
Message-ID: <308127.c2091140283@nixpkgs.nixlore.dev>
In-Reply-To: <308127@nixpkgs.nixlore.dev>
References: <308127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308127#issuecomment-2091140283
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense.  Ideally, we could get a list of files that were pulled-in during evaluation and prune everything else, but I have no idea how one would get that out of the current interpreter.
