From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Rename with nested attr paths
Date: Fri, 29 Nov 2024 18:01:30 +0000
Message-ID: <360121.c2508217506@nixpkgs.nixlore.dev>
In-Reply-To: <360121@nixpkgs.nixlore.dev>
References: <360121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360121#issuecomment-2508217506
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was kind of hoping that an elegant `mapAttrs` + direct recursion solution could fall out of this, but this `setAttrPathBySet` variation doesn't seem necessarily significantly better than the original `setAttrPath`, although a benchmark might prove otherwise.
