From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toot: 0.38.1 -> 0.38.2
Date: Thu, 16 Nov 2023 17:23:54 +0000
Message-ID: <267931.c1814903523@nixpkgs.nixlore.dev>
In-Reply-To: <267931@nixpkgs.nixlore.dev>
References: <267931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267931#issuecomment-1814903523
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: seems like the binary cache does not contains the Pleroma erlang dependencies. They've been bumped recently.

Building everything locally and checking the pleroma VM test still succeed before undrafting the PR.
