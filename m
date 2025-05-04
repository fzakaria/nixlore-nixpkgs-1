From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: init at 3.0.1
Date: Sun, 04 May 2025 06:20:04 +0000
Message-ID: <403234.c2849034043@nixpkgs.nixlore.dev>
In-Reply-To: <403234@nixpkgs.nixlore.dev>
References: <403234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403234#issuecomment-2849034043
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a maintainer of nix-init. Not aware of an alternative. However running nixfmt after nix-init should be easy enough for now. The evaluation error is a missing closing paranthese at the end of the file, which looks like it was introduced by you rather than nix-init.
