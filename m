From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nix: convert buildMachines to an attrset to allow overriding
Date: Fri, 21 Jun 2024 08:05:54 +0000
Message-ID: <321305.c2182227175@nixpkgs.nixlore.dev>
In-Reply-To: <321305@nixpkgs.nixlore.dev>
References: <321305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321305#issuecomment-2182227175
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is a need for ordering, we don't have any explicit ordering when using an attrset, do we? Or maybe I'm missing something?

I want to be able to override though, that's why I'd like this to be an attrset instead of a list.
