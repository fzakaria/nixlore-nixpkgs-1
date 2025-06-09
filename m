From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocmakelsp: wrap with cmake
Date: Mon, 09 Jun 2025 08:49:49 +0000
Message-ID: <414872.c2955112344@nixpkgs.nixlore.dev>
In-Reply-To: <414872@nixpkgs.nixlore.dev>
References: <414872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414872#issuecomment-2955112344
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use the cmake in the user's PATH? I've never seen a case where cmake can't be found in the PATH when developing CMake projects

Yeah, you're probably right. I might have jumped the gun a little with this one. Most other LSP packages appear to leave it open to the user as well.

@Freed-Wu What do you think?
