From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 26 Oct 2024 12:50:17 +0000
Message-ID: <351429.c2439572234@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-2439572234
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would result in Hydra running known‐insecure code with the protection of only the relatively porous Nix sandbox on Linux and no protection at all on Darwin. Given the huge potential for supply‐chain security attacks through a compromised builder, I don’t think that’s an acceptable risk.
