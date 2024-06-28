From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: increase priority for libvirt NSS modules
Date: Fri, 28 Jun 2024 05:46:11 +0000
Message-ID: <322980.c2196185890@nixpkgs.nixlore.dev>
In-Reply-To: <322980@nixpkgs.nixlore.dev>
References: <322980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322980#issuecomment-2196185890
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please include the test for the NSS lookup into the libvirt VM test, so we can make sure this doesn't regress unnoticed.
