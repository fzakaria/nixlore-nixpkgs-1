From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.protobuf5: 5.27.2 -> 5.28.0
Date: Sat, 31 Aug 2024 10:11:08 +0000
Message-ID: <338157.c2322851171@nixpkgs.nixlore.dev>
In-Reply-To: <338157@nixpkgs.nixlore.dev>
References: <338157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338157#issuecomment-2322851171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, this is not strictly needed now, but I would prefer to hard-code the sync whether than to rely on a comment.
Though, I can also add a comment to warn about updating the hash of the python derivation.

I don't because at some point it will be forgotten to update and we won't notice it because of FODs. Also the releases don't necessarily need to be in sync. So this will just cause trouble in the end.
