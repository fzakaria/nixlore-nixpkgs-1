From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Tue, 07 Jan 2025 20:28:33 +0000
Message-ID: <369259.c2576162982@nixpkgs.nixlore.dev>
In-Reply-To: <369259@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#issuecomment-2576162982
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needing `?dir=packaging/nix` would be the breaking change, as it's been there previously. Also yeah, an override-based approach would be nice.
