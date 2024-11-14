From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] add eval action
Date: Thu, 14 Nov 2024 22:52:37 +0000
Message-ID: <352808.c2477568437@nixpkgs.nixlore.dev>
In-Reply-To: <352808@nixpkgs.nixlore.dev>
References: <352808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352808#issuecomment-2477568437
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New PR: https://github.com/NixOS/nixpkgs/pull/356023

For just evaluation (and those only taking 5 minutes on each arch) instead of also building, I don't think we need to do the running-on-forks dance.
