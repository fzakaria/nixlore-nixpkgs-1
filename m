From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: increase priority for libvirt NSS modules
Date: Fri, 28 Jun 2024 11:25:12 +0000
Message-ID: <322980.c2196680788@nixpkgs.nixlore.dev>
In-Reply-To: <322980@nixpkgs.nixlore.dev>
References: <322980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322980#issuecomment-2196680788
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli If I understand what you're asking for, I already did that in #268887. If we wanted to make sure *this* PR doesn't regress, the libvirtd test would need to also have resolved enabled on the host side.
