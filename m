From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/deprecated: alias mapAttrsFlatten to mapAttrsToList
Date: Wed, 24 Jul 2024 10:04:23 +0000
Message-ID: <328381.c2247460710@nixpkgs.nixlore.dev>
In-Reply-To: <328381@nixpkgs.nixlore.dev>
References: <328381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328381#issuecomment-2247460710
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil, done. I’ve used `isInOldestRelease 2405` since we probably want to start printing warnings for NixOS 24.11 release (and unstable release channel) and hopefully remove this function in future releases to avoid confusion.
