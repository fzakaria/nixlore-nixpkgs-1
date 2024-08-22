From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.05] kanidm: 1.2.3 -> 1.3.3
Date: Thu, 22 Aug 2024 18:18:38 +0000
Message-ID: <336528.c2305371938@nixpkgs.nixlore.dev>
In-Reply-To: <336528@nixpkgs.nixlore.dev>
References: <336528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336528#issuecomment-2305371938
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing cherry pick is expected. Master has a set of changes for provisioning that are not in 24.05.
