From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Fri, 02 Aug 2024 21:26:43 +0000
Message-ID: <318614.c2266163986@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2266163986
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that `prependToVar` [is already documented](https://nixos.org/manual/nixpkgs/stable/#fun-prependToVar), but still not widely used, I wonder how much more documentation in this area will give us.

In this cases we should just use it, and especially find instances where this code could be used.
