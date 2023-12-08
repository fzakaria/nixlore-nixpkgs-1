From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 08 Dec 2023 22:06:56 +0000
Message-ID: <272380.c1847902304@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1847902304
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then maybe use the gradle coordination:

This gives an improvement of 46.123%, down to 100kb for this particular deps.json! It would be possible to squeeze another 0.3% if snapshots didn't exist, but whatever, that doesn't matter much.
