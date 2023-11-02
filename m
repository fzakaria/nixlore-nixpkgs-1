From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: automatically maintain PR approval labels via a GH action
Date: Thu, 02 Nov 2023 12:02:33 +0000
Message-ID: <264633.c1790602146@nixpkgs.nixlore.dev>
In-Reply-To: <264633@nixpkgs.nixlore.dev>
References: <264633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264633#issuecomment-1790602146
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build time is *not great*, given that we have a limited number of parallel actions.
