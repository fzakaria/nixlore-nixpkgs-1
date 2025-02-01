From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/image: added the option to compress to qcow2
Date: Sat, 01 Feb 2025 15:11:07 +0000
Message-ID: <359588.c2628989384@nixpkgs.nixlore.dev>
In-Reply-To: <359588@nixpkgs.nixlore.dev>
References: <359588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359588#issuecomment-2628989384
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be done in a separate derivation. You should first build an uncompressed image and then convert it to a compressed qcow in this second derivation.
