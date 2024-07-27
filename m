From: "1adept" <1adept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.95.0 -> 0.96.0
Date: Sat, 27 Jul 2024 09:31:04 +0000
Message-ID: <329681.c2254092235@nixpkgs.nixlore.dev>
In-Reply-To: <329681@nixpkgs.nixlore.dev>
References: <329681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329681#issuecomment-2254092235
X-GitHub-Login: 1adept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would i continue ? 
Should i disable `doCheck` for all systems or do something like `doCheck = ! stdenv.isDarwin; # Darwin tests fail since 0.96.0` since all other checks/tests apparently pass ?
