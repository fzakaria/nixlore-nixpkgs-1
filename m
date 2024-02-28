From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add assertions for migration to `extraConfig`/`configPackages`
Date: Wed, 28 Feb 2024 11:30:47 +0000
Message-ID: <291946.c1968787327@nixpkgs.nixlore.dev>
In-Reply-To: <291946@nixpkgs.nixlore.dev>
References: <291946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291946#issuecomment-1968787327
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the decision to force an user to package WirePlumber rules to be able to write a few rules for WP. Is there a reason why this assertion was thrown in, but not an extraConfig option?
