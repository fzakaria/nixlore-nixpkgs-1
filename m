From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Wed, 20 Nov 2024 18:33:35 +0000
Message-ID: <328890.c2489290859@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2489290859
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is looking better and more palatable over time. I still wonder if a more general fix could be implemented at the `security.wrappers` level, but I imagine that would require significant ceremony and/or investment in the effort by one of the nix VIPs. This seems like a pretty reasonable workaround in the meantime, if nothing else ("nothing is as permanent as a temporary fix" haha).

@pitkling thanks for all the effort you've put into this and for your excellent communication.
