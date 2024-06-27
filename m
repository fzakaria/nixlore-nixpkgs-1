From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: enable systemd support
Date: Thu, 27 Jun 2024 05:04:15 +0000
Message-ID: <322776.c2193704613@nixpkgs.nixlore.dev>
In-Reply-To: <322776@nixpkgs.nixlore.dev>
References: <322776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322776#issuecomment-2193704613
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I mark it broken for darwin then? Or does it build on your end?
Seems like there's some darwin-specific handling in the package expression, so I'd rather explicitly flag it broken if it is.
