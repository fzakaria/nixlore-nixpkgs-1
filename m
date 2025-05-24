From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sat, 24 May 2025 21:35:04 +0000
Message-ID: <385143.c2907086964@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2907086964
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while, but I finally got to handling the review. Hopefully this can land soon! :tada: (Though the current CI failure is something I've literally never seen, and I don't understand how any eval of my PR code could lead to a path with a trailing `/`… smells like a false positive but I'm not sure… and apparently the matrix chat agrees with me so I'll probably land while disregarding the failure if there are no objecting concerns in a reasonable amount of time)
