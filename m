From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mailpit: init
Date: Wed, 14 Aug 2024 13:09:39 +0000
Message-ID: <329657.c2288699086@nixpkgs.nixlore.dev>
In-Reply-To: <329657@nixpkgs.nixlore.dev>
References: <329657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329657#issuecomment-2288699086
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think mailpit listens on `0.0.0.0` by default to make it easily usable inside docker. For usage with nix I would suggest switching to the more secure `127.0.0.1` by default. What do you think?
Besides from that it LGTM! :)

Maybe we want to wait for the merge of #334352 and rebase again before merging this PR.
