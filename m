From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serie: init at 0.1.0
Date: Mon, 29 Jul 2024 16:30:09 +0000
Message-ID: <330843.c2256387521@nixpkgs.nixlore.dev>
In-Reply-To: <330843@nixpkgs.nixlore.dev>
References: <330843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330843#issuecomment-2256387521
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you need the Darwin `CoreGraphics` framework. https://github.com/nix-community/nix-init can detect and add these automatically FYI.
