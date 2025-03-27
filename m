From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xf86videovmware: fix 3d support with mesa
Date: Thu, 27 Mar 2025 13:34:44 +0000
Message-ID: <392492.c2758062494@nixpkgs.nixlore.dev>
In-Reply-To: <392492@nixpkgs.nixlore.dev>
References: <392492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392492#issuecomment-2758062494
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I was busy with other real life things. Do we know the closure size impact of readding XA?

@K900  Yes, I used the following command: `nix path-info -Sh $(nix-build --no-out-link -A mesa)`:
WIth XA: 859.2 MiB
Without XA: 845.9 MiB

That means a closure size increase of only 1.57% which is in my opinion ok.
