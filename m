From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchYarnDeps: properly accept src argument
Date: Fri, 14 Jun 2024 14:54:23 +0000
Message-ID: <319623.c2168214967@nixpkgs.nixlore.dev>
In-Reply-To: <319623@nixpkgs.nixlore.dev>
References: <319623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319623#issuecomment-2168214967
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I think I know why. It rebuilds because of the difference between `src` not existing and `src` being null.
