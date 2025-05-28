From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Wed, 28 May 2025 16:51:49 +0000
Message-ID: <411771.c2917000964@nixpkgs.nixlore.dev>
In-Reply-To: <411771@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#issuecomment-2917000964
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you use a dynamic user for this instead of allocating new static IDs?
We're trying to get rid of these static IDs, see the comment at the top of the file.
