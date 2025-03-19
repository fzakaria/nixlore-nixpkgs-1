From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: fix unixd config v2 support
Date: Wed, 19 Mar 2025 05:19:29 +0000
Message-ID: <391085.c2735364451@nixpkgs.nixlore.dev>
In-Reply-To: <391085@nixpkgs.nixlore.dev>
References: <391085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391085#issuecomment-2735364451
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any downsides if we force users to upgrade to v2? Then we might be able to use `mkRenamedOptionModule` to make users aware without breaking anything. But I am not sure what else v2 would entail.
