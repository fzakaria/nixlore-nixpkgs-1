From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antora-ui-default: update hash
Date: Wed, 01 Jan 2025 21:16:09 +0000
Message-ID: <369703.c2567148877@nixpkgs.nixlore.dev>
In-Reply-To: <369703@nixpkgs.nixlore.dev>
References: <369703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369703#issuecomment-2567148877
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for following up on this! I should also have caught it, but i now see that the attribute order in the fetcher may played a part in tripping me up. Could you order the attributes: `owner, repo, rev, hash`?
