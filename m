From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsdgames: fix build
Date: Fri, 03 Jan 2025 11:44:05 +0000
Message-ID: <369352.c2569098364@nixpkgs.nixlore.dev>
In-Reply-To: <369352@nixpkgs.nixlore.dev>
References: <369352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369352#issuecomment-2569098364
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fun part is: `hunt`, which is the actual build failure, doesn't seem to work with `huntd` from the same build anyway (even before gcc 14).
