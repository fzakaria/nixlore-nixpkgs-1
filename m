From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Thu, 21 Dec 2023 23:16:43 +0000
Message-ID: <274591.c1867042257@nixpkgs.nixlore.dev>
In-Reply-To: <274591@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#issuecomment-1867042257
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll merge this, because:
- I consider https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1434415794 resolved, and it's a minor comment anyways, and we can always improve this as we go
- I tested the workflow (https://github.com/tweag/nixpkgs/pull/81) and script again, all still works
- We don't need to wait for ofborg because this doesn't touch any packages
- I'll be watching CI a bit for the next hours to make sure everything goes smoothly

This allows me to proceed with finalising the next step for RFC 140:

- https://github.com/NixOS/nixpkgs/pull/275539
