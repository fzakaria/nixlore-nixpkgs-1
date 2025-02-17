From: "ipsavitsky" <ipsavitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor_recipes: use static user and group instead of DynamicUser
Date: Mon, 17 Feb 2025 23:19:48 +0000
Message-ID: <382858.c2664216879@nixpkgs.nixlore.dev>
In-Reply-To: <382858@nixpkgs.nixlore.dev>
References: <382858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382858#issuecomment-2664216879
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does Tandoor need a dedicated user, not a dynamic one?

Tandoor needs a media root directory, which sometimes may be hard to set for a dynamic user. People set a static user and override DynamicUser to set it.

e.g. [here](https://github.com/jvanbruegge/server-config/blob/e797c8bc3cd7f7222722972bf38acd58eb5fa8f4/vps/services/tandoor.nix) and [here](github.com/ipsavitsky/ipsavitsky/blob/main/nix/hosts/demeter/tandoor.nix)
