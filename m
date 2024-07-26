From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Fri, 26 Jul 2024 22:35:46 +0000
Message-ID: <311459.c2253597494@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#issuecomment-2253597494
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have my blessing to ignore the `pkgs/by-name` check failure! This kind of failure won't break master, and it's not worth trying to work around it when it's such a special case.

The real solution imo is to get away from the messy single `pkgs` namespace, which currently contains both packages, but also a whole lot else. But that's for another day :)
