From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: allow specifying FirewallMark mask
Date: Sat, 27 Jul 2024 22:08:14 +0000
Message-ID: <329262.c2254266464@nixpkgs.nixlore.dev>
In-Reply-To: <329262@nixpkgs.nixlore.dev>
References: <329262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329262#issuecomment-2254266464
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about any, but that'd be needed only if you want to enforce the range or some logic with the mask. I'm not sure we need to go this deep in our validations, and just ensuring int10 or hex numbers (with regex) in both sides would already be enough IMO.
